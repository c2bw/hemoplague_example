# HemoplagueExample

An example of an Elixir package with native code in [Blood](https://blood-lang.org), built with [Hemoplague](https://github.com/c2bw/hemoplague). Its users need neither Blood nor a C compiler.

- `native/words.blood` is the native code, and `lib/hemoplague_example.ex` binds it.
- `.github/workflows/release.yml` builds the libraries for Linux and macOS when a version is tagged.
- `hemoplague.checksums.json` holds their digests. It is written after the release:

  ```sh
  gh release download v0.1.0 --dir precompiled
  mix hemoplague.precompile --checksums precompiled
  ```

- `.github/workflows/install.yml` tests the package on machines without compilers.

The libraries contain the runtime of Blood, hence `LICENSE-Blood` and the notices beside it.
