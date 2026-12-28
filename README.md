# sona-irc

IRC in a window made for screen readers.

sona-irc is based on Sona Chat's window, without the voice: no
microphone, no speakers, no sound settings. Just IRC text chat: the
servers you saved, your channels and people, a log that is also spoken,
and a message box. Tab moves from view to view, Enter connects, F1
explains the keys, and every action is in the menus.

## What is here

- `sona-irc` — the program. Needs GTK 3 and pygobject.
- `flake.nix` — pins nixpkgs so `nix build` works anywhere.
- `sona-irc.desktop` — the desktop entry, so it shows in your programs.
- `README.txt` — the plain-text read me.
- `README.md` — this file.
- `LICENSE` — the license text.
- `package.nix` — how Sona Linux builds this program.

## Running it

    sona-irc

Or from this folder:

    python3 sona-irc

Add a server with Insert, press Enter on it to connect, and join a
channel from the Channels menu. Your nick and other settings are in the
Settings menu. From a script:

    sona-irc --server chat.example.com --nick Anna --channel "#sona"
    sona-irc --command "/join #sona"

## Building it

    nix build
    ./result/bin/sona-irc

`nix run` opens it straight away. The first build writes `flake.lock`,
which pins nixpkgs.

## Checking it

    sona-irc --self-test

This runs built-in checks without connecting anywhere. It needs no
display.

## Notes

Servers are saved in `~/.config/sona-irc/servers.conf`, settings in
`~/.config/sona-irc/prefs.json`, session logs (when switched on) in
`~/sona-irc-logs/`.

The connection uses safe TLS on port 6697 unless you switch TLS off for
that server. If the line drops, sona-irc tries again on its own and
rejoins your channels; Disconnect stops it. File sending (DCC) is
refused with a plain message: it is not built in.

## License

AGPL-3.0-only. See `LICENSE`.
