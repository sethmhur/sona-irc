# sona-irc: a small IRC client for Sona Linux.
#
# Sona builds it from here: pkgs.callPackage on this file, with no
# extra arguments. To build it by hand the same way:
#   nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
{ lib, stdenv, makeWrapper, wrapGAppsHook3, gobject-introspection
, python3, gtk3, glib, gsettings-desktop-schemas, at-spi2-core
, libcanberra-gtk3 }:

let
  python = python3.withPackages (ps: [ ps.pygobject3 ]);
in
stdenv.mkDerivation {
  pname = "sona-irc";
  version = "0.1";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./sona-irc
      ./sona-irc-gui
      ./HELP.txt
      ./README.txt
      ./README.md
      ./LICENSE
    ];
  };

  nativeBuildInputs = [ makeWrapper wrapGAppsHook3 gobject-introspection ];

  buildInputs = [
    gtk3
    gsettings-desktop-schemas
    at-spi2-core
    libcanberra-gtk3
    python
  ];

  # Both programs stay next to HELP.txt in share/, the way they find it.
  # Plain wrappers in bin/ call them.
  installPhase = ''
    mkdir -p $out/bin $out/share/sona-irc
    cp sona-irc sona-irc-gui HELP.txt README.txt README.md LICENSE $out/share/sona-irc/
    chmod +x $out/share/sona-irc/sona-irc $out/share/sona-irc/sona-irc-gui
    makeWrapper ${python3}/bin/python3 $out/bin/sona-irc \
      --add-flags "$out/share/sona-irc/sona-irc"
    makeWrapper ${python}/bin/python3 $out/bin/sona-irc-gui \
      --add-flags "$out/share/sona-irc/sona-irc-gui"
  '';

  # The GUI wrapper needs Gtk's typelibs and the message sound player.
  # wrapGAppsHook3 adds the rest (schemas, icons, modules).
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix GI_TYPELIB_PATH : "${gtk3}/lib/girepository-1.0"
      --prefix GI_TYPELIB_PATH : "${glib.out}/lib/girepository-1.0"
      --prefix PATH : "${libcanberra-gtk3}/bin"
    )
    if [ -n "$GI_TYPELIB_PATH" ]; then
      gappsWrapperArgs+=(--prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH")
    fi
  '';

  # The programs' own checks. The GUI one also proves Gtk loads,
  # as it imports gi before it notices the flag.
  doInstallCheck = true;
  installCheckPhase = ''
    # Gtk wants a writable cache; the sandbox home is not writable.
    export HOME=$TMPDIR XDG_CACHE_HOME=$TMPDIR
    $out/bin/sona-irc --self-test
    $out/bin/sona-irc-gui --self-test
  '';

  meta = with lib; {
    description = "Small accessible IRC client, console and GTK window";
    homepage = "https://github.com/sethmhur/sona-irc";
    license = licenses.gpl3Only;
    mainProgram = "sona-irc";
    platforms = platforms.linux;
  };
}
