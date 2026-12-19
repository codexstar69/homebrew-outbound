# Homebrew tap for Outbound

[Outbound](https://outboundfirewall.com/) is a firewall for macOS. It shows which apps connect to the
internet and lets you allow or block each connection.

## Install

```sh
brew install --cask codexstar69/outbound/outbound
```

Use the full name as written: Homebrew 7 and later refuse a bare `brew install --cask outbound` from a
tap it has not been told to trust.

Outbound needs macOS 14 or later and must stay in `/Applications`, so do not set `--appdir`.
The download is the same signed and notarized disk image that
[outboundfirewall.com](https://outboundfirewall.com/) serves.

**Outbound is already installed from the disk image?** Add `--adopt`, which keeps your copy and only
records it with Homebrew. Do not use `--force`.

```sh
brew install --cask --adopt codexstar69/outbound/outbound
```

## Update

Outbound updates itself. `brew upgrade --cask outbound` also works. After a Homebrew upgrade, quit any
open Outbound window, then open Outbound once so that it can update its network filter. macOS may ask
whether to open Outbound a few seconds after the upgrade, before you open it yourself: choose Open. Until
you do, Outbound's menu bar item is gone and `outboundctl` does not answer. The previous filter keeps
enforcing your rules meanwhile.

- Because Outbound updates itself, this tap can be older than your copy. Do not use `brew reinstall`
  or `--force` to put an older version over a newer one.
- If your organisation manages Outbound's updates, do not upgrade it with Homebrew: `brew upgrade`
  does not read those settings.
- If an upgrade was interrupted and Outbound no longer opens, run
  `brew reinstall --cask codexstar69/outbound/outbound`, then open Outbound.

## Remove

Outbound adds a network filter (a system extension). Homebrew cannot remove it, and `brew uninstall`
does not quit Outbound. Remove it in the app first:

1. Open Outbound, go to **Settings > General** and click **Remove Outbound…**. macOS asks for Touch ID
   or your password, and may ask for an approval in System Settings or for a restart.
2. Then run `brew uninstall --cask outbound`.

The app refuses removal while its settings are locked or when the Mac's administrator forbids it. Do
not uninstall with Homebrew in that case.

If the app is deleted first, the filter may keep running with its last rules and with nothing to change
them. Install Outbound again and use Remove Outbound, or turn the filter off in **System Settings >
Network**, under **Filters** (**VPN & Filters** on some versions of macOS).

`brew uninstall --zap` and `brew reinstall --zap` also move your rules, settings and history to the
Trash. Neither turns the filter off. The licence stays in your keychain.

## Command-line tool

`outboundctl` is inside the app:

```sh
alias outboundctl='/Applications/Outbound.app/Contents/MacOS/outboundctl'
outboundctl status
```

Use the full path or an alias, not a symlink: in 1.5.8 a symlinked copy prints `filter: unknown` for
`outboundctl status`.
