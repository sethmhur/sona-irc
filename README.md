# sona-irc

A small IRC client for Sona Linux.

sona-irc lets you chat on IRC servers from the console. It prints one
plain line per chat event, with no colors and no screen tricks, so
Fenrir and other screen readers can read it all.

## What is here

- `sona-irc` — the console program. Needs only Python 3, nothing else.
- `sona-irc-gui` — a window for the same chat. Needs GTK 3 and pygobject.
  New chat is spoken through your screen reader.
- `HELP.txt` — the help file. Both programs show it for `/help` and `--help`.
- `README.txt` — the plain-text read me.
- `README.md` — this file.
- `LICENSE` — the license text.
- `package.nix` — how Sona Linux builds this program.

## Running it

    python3 sona-irc YOURNAME chat.example.com "#room"

Or make it runnable and put it on your PATH:

    chmod +x sona-irc

Then:

    sona-irc YOURNAME chat.example.com "#room"

Type `/help` inside for all commands, or read `HELP.txt`.

The window instead:

    python3 sona-irc-gui YOURNAME chat.example.com "#room"

Or open it empty and press Connect.

## Checking it

    python3 sona-irc --self-test

This runs built-in checks without connecting anywhere.

## Notes

The connection uses safe TLS on port 6697 unless you say `--no-tls`.
File sending (DCC) is refused with a plain message: it is not built in.
There is no address book yet: give your name and server each time.

## License

GPL-3.0, the same as other Sona programs. See `LICENSE`.
