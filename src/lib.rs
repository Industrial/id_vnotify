//! nixos-update-notifier: tells the operator what an update is waiting on (an open
//! lock-bump PR, a pending reboot) and which packages an upstream bump would change.
//!
//! The source is Voltaic (`src/*.vlt`); `build.rs` compiles it into `OUT_DIR` and these
//! `include!`s are the only Rust in the library.

// Lints on the *shape* of Voltaic's emitted Rust, not on decisions in the source.
#![allow(
    clippy::no_effect,
    clippy::unused_unit,
    clippy::collapsible_if,
    clippy::manual_flatten,
    clippy::just_underscores_and_digits,
    clippy::redundant_closure,
    clippy::needless_borrows_for_generic_args,
    clippy::field_reassign_with_default
)]

pub mod diff {
    include!(concat!(env!("OUT_DIR"), "/diff.rs"));
}

pub mod format {
    include!(concat!(env!("OUT_DIR"), "/format.rs"));
}

pub mod notify {
    include!(concat!(env!("OUT_DIR"), "/notify.rs"));
}

pub mod lock {
    include!(concat!(env!("OUT_DIR"), "/lock.rs"));
}

pub mod config {
    include!(concat!(env!("OUT_DIR"), "/config.rs"));
}

pub mod build {
    include!(concat!(env!("OUT_DIR"), "/build.rs"));
}

pub mod pending {
    include!(concat!(env!("OUT_DIR"), "/pending.rs"));
}

pub mod run {
    include!(concat!(env!("OUT_DIR"), "/run.rs"));
}

pub mod app {
    include!(concat!(env!("OUT_DIR"), "/app.rs"));
}
