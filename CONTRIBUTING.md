# Development

## Layout

| Path | Contents |
| --- | --- |
| `src` | Luau modules, one file per element |
| `dist` | Built files that users load |
| `docs` | Moonwave guide pages |
| `example` | Script that shows every element |
| `scripts` | Build and test scripts |
| `tests` | Roblox API stub and smoke test |

## Build

The build script joins the modules into one file, then darklua minifies it.

```sh
node scripts/build.mjs
```

Output:

- `dist/LoaUI.luau`, the minified file that users load
- `dist/LoaUI.debug.luau`, the same file without minification, for reading stack traces

The build fails when a source file contains a comment line.

## Test

The smoke test runs the library in a headless Luau runtime with a small Roblox API stub. It builds a window, creates every element, clicks controls, saves and loads a config, then destroys the window.

```sh
node scripts/test.mjs
```

Run the same test against the minified build:

```sh
LIQUID_BUNDLE=min node scripts/test.mjs
```

Set `LUAU_BIN` if the Luau interpreter is not at the default path.

## Docs

```sh
moonwave build
```

The site is written to `build`. The `Docs` workflow publishes it to GitHub Pages on every push to `main`.
