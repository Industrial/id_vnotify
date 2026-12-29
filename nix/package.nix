# The nixos-update-notifier binary, built from Cargo.lock alone: no generated
# Cargo.nix, so a dependency bump (equilibrium's, or anyone's) needs no
# regeneration step.
#
# vdiff (Industrial/id_vdiff) lists the package changes (`vdiff --json`). Pass
# it as `vdiff`; the wrapper then points NIXOS_UPDATE_VDIFF at its absolute
# store path. Without it the notifier finds `vdiff` on PATH, and `--differ nix`
# (NIXOS_UPDATE_DIFFER=nix) uses `nix store diff-closures` instead.
{
  lib,
  rustPlatform,
  pkg-config,
  makeWrapper,
  nix,
  git,
  coreutils,
  util-linux,
  curl,
  vdiff ? null,
}: let
  manifest = (lib.importTOML ../Cargo.toml).package;
in
  rustPlatform.buildRustPackage {
    pname = manifest.name;
    inherit (manifest) version;
    src = lib.fileset.toSource {
      root = ../.;
      # The vdiff --json captures the parser tests read.
      fileset = lib.fileset.unions [../Cargo.toml ../Cargo.lock ../build.rs ../src ../tests/fixtures];
    };
    cargoLock.lockFile = ../Cargo.lock;
    doCheck = true;

    nativeBuildInputs = [
      pkg-config
      makeWrapper
    ];

    # notify-rust / zbus talk to the session bus at runtime; no link-time dbus needed.

    postInstall = ''
      wrapProgram $out/bin/nixos-update-notifier \
        --prefix PATH : ${lib.makeBinPath [nix git coreutils util-linux curl]}${lib.optionalString (vdiff != null) " \\\n        --set-default NIXOS_UPDATE_VDIFF ${lib.getExe vdiff}"}
    '';

    passthru = {inherit vdiff;};

    meta = {
      inherit (manifest) description;
      homepage = manifest.repository;
      license = lib.licenses.mit;
      platforms = lib.platforms.linux;
      mainProgram = "nixos-update-notifier";
    };
  }
