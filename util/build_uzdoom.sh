#!/bin/bash

# This script must be run from the repo root: util/build_uzdoom.sh
# When running this script manually (without GitHub Actions),
# then first do: git clone https://github.com/gzuidhof/coi-serviceworker.git

# _site is the standard directory name when uploading to GitHub Pages
# See: https://github.com/actions/upload-pages-artifact#inputs-
mkdir -p _site
cd _site

# Clean start
rm -rf *

# Will deploy our PWAD files
cp -pr ../wad/* .

# Will deploy coi-serviceworker
cp -p ../coi-serviceworker/coi-serviceworker.min.js .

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

# Build a simple launcher page
# TODO - dynamically pick up every *.wad; nice job for Jekyll & Liquid!!!
cp -p ../html/* .
#ls *.[Ww][Aa][Dd] | sed 's|.*|- [&](uzdoom.html?iwad=freedoom2.wad\&file=&)|;1i # Maze Hell' > index.md
