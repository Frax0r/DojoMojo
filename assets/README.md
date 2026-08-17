# Asset source and runtime policy

Keep editable masters under `assets/source/**` and reviewed game-ready exports
under `game/DojoMojo.Game/assets/**`. Do not duplicate a binary unless the game
and its editable source genuinely require distinct files.

Git LFS owns the non-mergeable formats declared in the root `.gitattributes`,
including raster art, editable art and 3D masters, audio, fonts, video, and
binary Godot resources. Text sources such as SVG, JSON, shaders, `.tscn`, and
`.tres` remain ordinary Git.

Never commit `.godot` imports, `.pck` files, packaged builds, CI artifacts,
test results, caches, or exported build roots. The repository asset guard rejects
those paths and any tracked file larger than 5 MiB that is not resolved through
LFS. A justified exception requires a reviewed policy change; there is no local
bypass list.

The existing character-reference PNG is converted prospectively when the user
stages the DD-013 checkpoint. Repository history is not rewritten.
