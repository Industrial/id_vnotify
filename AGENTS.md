# Agent instructions

id_vnotify is one small tool in its own repository: a crate (`id_vnotify`, binary
`nixos-update-notifier`) and a flake (package, overlay, checks). It is part of a set of `id_v*`
tools kept on each other's latest releases by
[equilibrium](https://github.com/Industrial/equilibrium). It was extracted from
nixos-dotfiles `rust/tools/nixos-update-notifier`, which consumes the tagged release.

## Layout

| Path | What |
|------|------|
| `src/lib/*.rs` | The library: config, lock, diff, build, pending, format, notify, run |
| `src/main.rs`, `tests/fixtures` | The entry point; real `vdiff --json` captures for the parser tests |
| `nix/package.nix` | The package, from `Cargo.lock` alone (no generated Cargo.nix) |
| `devenv.nix` | The development environment; `flake.nix` never imports it |

## Commands

Run everything through devenv; nothing else is assumed on PATH.

```sh
devenv shell -- check       # fmt, clippy -D warnings, tests, cargo package
devenv shell -- check-nix   # alejandra, nix flake check
devenv shell -- coverage    # cargo llvm-cov, then id_vcov report (not a gate yet)
devenv test                 # check and check-nix: the CI gate
```

## Rules

- The binary name (`nixos-update-notifier`) never changes: hosts, units and scripts call it.
- Plain Rust for now; the Voltaic + id_effect port is an open issue.
- Voltaic and id_effect, once used, are pinned exactly (`=x.y.z`).
- `Cargo.lock` is committed and is what Nix builds from. Never hand-edit it.
- Commits are conventional (`feat:`, `fix:`, `chore:` …): equilibrium picks the
  next release version from them.

## Releases

A tag `vX.Y.Z` is a release. `publish.yml` checks the tag against Cargo.toml's
version, creates the GitHub Release, attaches the binary, .crate, SBOM and build
provenance, and publishes to crates.io. Tags are not signed. Flake consumers pin
the tag (`github:Industrial/id_vnotify/vX.Y.Z`), and equilibrium moves that pin.
