# Maze Hell

Kies een WAD file en klik op _Play_ om de UZDoom game engine te starten in je browser.

{% for wad in site.static_files %}
{% assign ext = wad.extname | downcase %}
{% if ext == ".wad" %}
- [Play](uzdoom.html?iwad=freedoom2.wad&file={{ wad.name | uri_escape }}&warp=1&skill=1) or
  [download]({{ wad.path }}) {{ wad.name }}
{% endif %}
{% endfor %}
