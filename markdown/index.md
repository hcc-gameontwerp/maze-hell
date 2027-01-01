# Maze Hell - direct speelbaar

Kies een WAD file uit onderstaande lijst.

{% for wad in site.static_files %}
{% assign ext = wad.extname | downcase %}
{% if ext == ".wad" %}
- [Play](uzdoom.html?iwad=freedoom2.wad&file={{ wad.name | uri_escape }}&warp=1&skill=1) or
  [download]({{ wad.name }}) `{{ wad.name }}`
{% endif %}
{% endfor %}

Met dank aan:
- [uzdoom-wasm](https://github.com/abootnet/uzdoom-wasm)
- [freedoom](https://github.com/freedoom/freedoom)
- [coi-serviceworker](https://github.com/gzuidhof/coi-serviceworker)
- [GitHub Pages](https://docs.github.com/en/pages)
