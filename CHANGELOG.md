# Changelog

## 0.2.5 - 2027-01-02

### Fixes and other changes

- chore(deps): bump 2 dependencies to their latest releases (#14) (777a5d6)

## 0.2.4 - 2027-01-02

### Fixes and other changes

- chore(deps): bump 2 dependencies to their latest releases (#11) (65774f1)

## 0.2.3 - 2027-01-01

### Fixes and other changes

- chore(deps): bump id_effect to v0.15.0 (#8) (072386e)

## 0.2.2 - 2026-12-31

### Fixes and other changes

- fix(deps): back to id_effect 0.13.0 (#5) (4491e2c)

## 0.2.1 - 2026-12-30

### Fixes and other changes

- chore(deps): bump id_effect to v0.14.0 (#3) (431bafa)

## 0.2.0 - 2026-12-29

Ported to Voltaic 3.1.0 (`src/*.vlt`, compiled by `build.rs`) on id_effect 0.13.0: the
run is an id_effect `Effect` (the pending lookup, its notices and the upstream check are
its steps). Behaviour, the binary name, flags, environment variables, output and exit codes
are unchanged. Library API: `Notifier::notify` takes `&self`, `run_check` takes the
config and an `Arc<dyn Notifier>` by value and returns the effect, and the
`CheckOutcome` variants with data are positional.

## 0.1.0 - 2026-12-28

First version in its own repository: extracted from
[nixos-dotfiles](https://github.com/Industrial/nixos-dotfiles) `rust/tools/nixos-update-notifier`
with its history. The binary is still `nixos-update-notifier`.
