The three `longos-start-*.svg` files are original LongOs Start button artwork:
`color` for normal, `hover` for the pointer-over state, and `pressed` while
clicked or while the menu is open.

The mark uses LongOs' teal and blue identity and is rendered into transparent
40 x 40 PNG resources consumed by Explorer's WIC renderer. All states use the
same canvas, so the logo keeps its position and scale while leaving room for
the glow. Explorer retains its existing 36-pixel image size, DPI scaling, and
button margins. Disabled and keyboard-focused buttons reuse the normal artwork.

The PNGs are generated with `@resvg/resvg-js` 2.6.2. To regenerate them from
the repository root using a temporary dependency directory:

```sh
orb_tools_dir=$(mktemp -d)
npm install --prefix "$orb_tools_dir" --no-audit --no-fund @resvg/resvg-js@2.6.2
NODE_PATH="$orb_tools_dir/node_modules" node media/graphics/start-button/render.js
```

Normal builds use the checked-in PNG resources and do not require Node.js or
resvg.
