cask "outbound" do
  version "2.0.2,104"
  sha256 "3c08d14e121230c0cc6b9cf15357ccd4807880f599eba26ee4717cbe53f9f4aa"

  url "https://outboundfirewall.com/downloads/Outbound-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Outbound"
  desc "Firewall that shows and controls which apps connect to the internet"
  homepage "https://outboundfirewall.com/"

  # The feed can carry beta entries (they have a channel); the cask follows the stable ones only.
  livecheck do
    url "https://outboundfirewall.com/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.nice_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Outbound.app"

  # No uninstall stanza on purpose. Homebrew has no directive that removes a system extension, and
  # uninstall directives such as `quit` and `launchctl` also run on every upgrade and reinstall.
  # Quitting or unloading the background agent would take away the only thing that tells a person
  # the filter is still on, and the agent is what hands the filter over to a new build after an
  # upgrade. Removal is done in the app (see the caveats). If the app's own removal has already
  # moved Outbound.app to the Trash, `brew uninstall` skips the missing app.

  # A subset of the per-user paths the app's own removal deletes, plus WebKit. Left out on purpose:
  # ~/Library/Application Support/Outbound (only its DNS folder is listed) and
  # ~/Library/Application Support/OutboundRemoval (the removal journal), which the app keeps.
  zap trash: [
    "~/Library/Application Scripts/5GS535L4GD.com.outboundfirewall.outbound",
    "~/Library/Application Scripts/com.outboundfirewall.outbound",
    "~/Library/Application Scripts/com.outboundfirewall.outbound.agent",
    "~/Library/Application Scripts/com.outboundfirewall.outbound.blocklist-helper",
    "~/Library/Application Scripts/com.outboundfirewall.outbound.cleanup",
    "~/Library/Application Scripts/com.outboundfirewall.outbound.ctl",
    "~/Library/Application Scripts/com.outboundfirewall.outbound.filter",
    "~/Library/Application Scripts/com.outboundfirewall.outbound.widget",
    "~/Library/Application Support/com.outboundfirewall.outbound",
    "~/Library/Application Support/Outbound/DNS",
    "~/Library/Caches/com.outboundfirewall.outbound",
    "~/Library/Caches/com.outboundfirewall.outbound.agent",
    "~/Library/Containers/com.outboundfirewall.outbound.blocklist-helper",
    "~/Library/Containers/com.outboundfirewall.outbound.widget",
    "~/Library/Group Containers/5GS535L4GD.com.outboundfirewall.outbound",
    "~/Library/HTTPStorages/com.outboundfirewall.outbound",
    "~/Library/HTTPStorages/com.outboundfirewall.outbound.binarycookies",
    "~/Library/Preferences/5GS535L4GD.com.outboundfirewall.outbound.plist",
    "~/Library/Preferences/com.outboundfirewall.outbound.agent.plist",
    "~/Library/Preferences/com.outboundfirewall.outbound.plist",
    "~/Library/Saved Application State/com.outboundfirewall.outbound.agent.savedState",
    "~/Library/Saved Application State/com.outboundfirewall.outbound.savedState",
    "~/Library/WebKit/com.outboundfirewall.outbound",
  ]

  caveats <<~EOS
    Outbound adds a network filter (a system extension) when you first open it.
    Homebrew cannot remove that filter, and `brew uninstall` does not quit
    Outbound.

    If Outbound's window is open during an upgrade from a version before 2.0,
    the old window may show the Setup screen. Quit Outbound with Command-Q,
    choose Discard Choices if asked, and open it again. The previous filter
    keeps enforcing your rules until then.

    To remove Outbound, first open it, go to Settings > General and click
    "Remove Outbound...". macOS asks for Touch ID or your password, and may ask
    for an approval in System Settings or for a restart. Then run
    `brew uninstall --cask outbound`. The app refuses removal while its
    settings are locked or when the Mac's administrator forbids it: do not
    uninstall with Homebrew in that case.

    If the app is deleted first, the filter may keep running with its last
    rules and with nothing to change them. Install Outbound again and use
    Remove Outbound, or turn the filter off in System Settings > Network,
    under Filters (VPN & Filters on some versions of macOS).

    `brew uninstall --zap` and `brew reinstall --zap` move your rules, settings
    and history to the Trash. Neither turns the filter off.

    After `brew upgrade`, quit any open Outbound window, then open Outbound
    once so that it can update its network filter. macOS may ask whether to
    open Outbound a few seconds after the upgrade, before you open it
    yourself: choose Open. Until you do, Outbound's menu bar item is gone
    and `outboundctl` does not answer. The previous filter keeps enforcing
    your rules meanwhile.

    Outbound updates itself, so this cask can be older than your copy. Do not
    use `brew reinstall` or `--force` to put an older version over a newer one.

    Keep the app in /Applications: do not set --appdir.

    The command-line tool is inside the app. Run it by its full path or through
    an alias, not through a symlink (in 1.5.8 a symlinked copy prints
    "filter: unknown" for `outboundctl status`):
      alias outboundctl='/Applications/Outbound.app/Contents/MacOS/outboundctl'

    More: https://github.com/codexstar69/homebrew-outbound#readme
  EOS
end
