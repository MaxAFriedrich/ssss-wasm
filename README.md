# ssss wasm port

This is a WebAssembly port of [ssss-0.5](http://point-at-infinity.org/ssss/) — an
implementation of Shamir's Secret Sharing Scheme.

The original program splits a secret into N shares, requiring at least T of them
to reconstruct the original secret. This port compiles the unmodified C source
(`ssss.c`) to WebAssembly via Emscripten, producing a single self-contained HTML
file (`ssss.html`) that runs entirely locally in the browser.

## Approach

The port aims to wrap the original source as minimally as possible. No changes
are made to `ssss.c` — all platform-specific functionality (termios, sys/mman,
/dev/random, seteuid) is provided via stub headers in `wasm/include/` and a
small `wasm/stubs.c`. The GMP dependency is satisfied by mini-gmp (from GMP
6.3.0), compiled alongside the rest of the source.

The resulting HTML file embeds the WebAssembly module as base64 and includes a
simple UI for both split and combine operations. The module can also be used
programmatically — `Module.callMain(args)` and custom `Module.print`/`Module.printErr`
handlers allow integration into other projects.

## Build

Requires Docker.

```
make wasm
```

This builds the Docker image from `Dockerfile`, compiles the C source with
Emscripten, and copies `ssss.html` to the project root.

## Output

- `ssss.html` — self-contained HTML file (WASM + JS glue + UI, ~60 KB)

## Usage

Open `ssss.html` in any modern browser. Use the Split tab to generate shares
from a secret, and the Combine tab to recover a secret from shares.

## Licence

This wrapper was written by AI and is not the work of the author of this
repository. Refer to the included `LICENCE` file for the original ssss licensing
terms, which this wrapper is also licensed under.
