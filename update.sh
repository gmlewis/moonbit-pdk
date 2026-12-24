#!/bin/bash -ex
moon update && rm -rf _build .mooncakes
moon fmt && moon info
# As of moonc v0.6.31+b5b06ff93, `--target native` no longer works.
# moon test --target all
# As of moonc v1.0.0-rc3+59b6157b9 (2026-12-22), there is a compiler
# bug that needs the following workaround for the `wasm` target:
# https://github.com/moonbitlang/moon/issues/2826#issuecomment-8017284250
moon test -j 12 --target wasm-gc --deny-warn
MOON_SEPARATE_COMPILATION=0  moon test -j 12 --target wasm --deny-warn
moon test -j 12 --target js --deny-warn
