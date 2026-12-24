#!/bin/bash

# This script must be run from the repo root: util/build_uzdoom.sh
# When running this script manually (without GitHub Actions),
# then first do: git clone https://github.com/gzuidhof/coi-serviceworker.git

# Build into temparary folder; is the source folder for jekyll-build-pages
mkdir -p tmp_jekyll
cd tmp_jekyll

# Stuff that needs to be deployed to GitHub Pages
cp -p ../{markdown,wad}/* ../coi-serviceworker/coi-serviceworker.min.js .

# Download UZDoom software
# Note: uzdoom.data contains the bundled freedoom{1,2}.wad
wget https://uzdoom.bootnet.io/index.html -O uzdoom.html
wget https://uzdoom.bootnet.io/uzdoom.{data,js,wasm}
wget https://uzdoom.bootnet.io/uzdoom-{loader,melt,touch}.js
wget https://uzdoom.bootnet.io/{brightmaps,game_support,game_widescreen_gfx,lights,uzdoom}.pk3
wget -P fm_banks https://uzdoom.bootnet.io/fm_banks/{GENMIDI.GS.wopl,gs-by-papiezak-and-sneakernets.wopn}
wget -P soundfonts https://uzdoom.bootnet.io/soundfonts/uzdoom.sf2

# Inject coi-serviceworker into uzdoom.html
sed -i 's|</head>|<script>window.coi={coepCredentialless:()=>false};</script><script src="coi-serviceworker.min.js"></script>&|' uzdoom.html

# Inject JavaScript into UZDoom loader to side-load our PWAD files
sed -i 's|await resolveSideloadedIwad();|& for(const m of state.mods){const p=IDB_WAD_MOUNT+"/"+m.name;if(m.persisted\&\&!fsExists(p))FS.writeFile(p,await fetchWithProgress(document.location.pathname.replace(/[^/]*$/,m.name)));}|' uzdoom-loader.js
