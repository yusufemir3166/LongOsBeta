# LongOs boot menu artwork and assets

The graphical boot menu uses the LongOs visual identity: a deep navy surface
(`#101A2B`), a teal accent (`#35D0BA`), and a centered **LongOs** wordmark
rendered by the boot UI itself. The wordmark is text, not a rasterized upstream
logo. No LiberNT logo artwork is embedded in the boot manager.

The menu's font and monochrome interface icons are embedded into the UEFI
executable at build time. `icons.alpha` contains coverage masks for the
Desktop, Chevron Right, Arrow Left and Cursor symbols. The original SVG icon
sources are retained in this directory and their license is in `LICENSE`.
The UI applies its foreground color when drawing these masks.

The menu enumerates operating-system entries from the machine's BCD store.
Their descriptions and boot configuration remain independent of the LongOs
brand shown in the menu header. Windows Boot Manager entries are detected and
shown separately.

Startup choices follow the supported subset of Microsoft's Windows startup
settings. The graphical and text boot menus both support editing the selected
entry's kernel load options for the current boot.
