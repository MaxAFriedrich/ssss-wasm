FROM emscripten/emsdk:4.0.5 AS build

RUN apt-get update && apt-get install -y wget xz-utils && rm -rf /var/lib/apt/lists/*

RUN wget -q https://gmplib.org/download/gmp/gmp-6.3.0.tar.xz \
    && tar xf gmp-6.3.0.tar.xz \
    && mkdir -p /build/gmp \
    && cp gmp-6.3.0/mini-gmp/mini-gmp.h /build/gmp/ \
    && cp gmp-6.3.0/mini-gmp/mini-gmp.c /build/gmp/

COPY ssss.c /build/
COPY wasm/include/termios.h /build/include/termios.h
COPY wasm/include/sys/mman.h /build/include/sys/mman.h
COPY wasm/include/gmp.h /build/include/gmp.h
COPY wasm/stubs.c /build/
COPY wasm/wasm_pre.js /build/
COPY wasm/wasm_post.js /build/
COPY shell.html /build/

WORKDIR /build

RUN emcc -c /build/gmp/mini-gmp.c -o mini-gmp.o -I/build/include
RUN emcc -c stubs.c -o stubs.o -I/build/include
RUN emcc -O2 -c ssss.c -o ssss.o -I/build/include -I/build/gmp -Wno-memset-transposed-args
RUN emcc -O2 \
    mini-gmp.o stubs.o ssss.o \
    -o ssss.html \
    --shell-file /build/shell.html \
    --pre-js /build/wasm_pre.js \
    --post-js /build/wasm_post.js \
    -s SINGLE_FILE=1 \
    -s NO_EXIT_RUNTIME=1 \
    -s EXIT_RUNTIME=0 \
    -s FORCE_FILESYSTEM=1 \
    -s "EXPORTED_RUNTIME_METHODS=['callMain','FS','print','printErr']" \
    -s "EXPORTED_FUNCTIONS=['_main','_ssss_reset_getopt']" \
    -s ALLOW_MEMORY_GROWTH=1

FROM alpine:3.19 AS export
COPY --from=build /build/ssss.html /ssss.html
