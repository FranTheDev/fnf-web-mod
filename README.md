# FNF: Lullaby - Web Port

This is a web port of the "Fnf: lullaby" mod for Friday Night Funkin' Psych Engine, playable directly in the browser.

## Features
- **Week: Hypno's Lullaby** - Includes songs "safety-lullaby" and "monochrome"
- Custom characters: Hypno, Gold, BF variants
- Custom pause menu with Game Boy aesthetic
- Custom ratings system
- Custom stages: Alley and Monochrome

## Play Online
[Play on GitHub Pages](https://shadow.github.io/fnf-web-mod/) (replace with your GitHub username)

## Local Development

### Prerequisites
- Haxe 4.3+
- Lime/OpenFL

### Building
```bash
# Install dependencies
haxelib install flixel 5.6.1
haxelib install flixel-addons 3.2.2
haxelib install tjson 1.4.0
haxelib install hscript-iris 1.1.3
haxelib install flxanimate
haxelib install lime

# Build for HTML5
lime build html5 -release -final

# The output will be in export/release/html5/bin/
```

## Credits
- **Original Mod**: "Fnf: lullaby" by the mod creators
- **Psych Engine**: By ShadowMario and contributors
- **Friday Night Funkin'**: By ninjamuffin99, PhantomArcade, kawaisprite, evilsk8r

## License
This project is for educational/non-commercial purposes. Original FNF assets belong to their respective creators.