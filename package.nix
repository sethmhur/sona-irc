# sona-irc: IRC in a window made for screen readers.
#
# Sona builds it from here: pkgs.callPackage on this file, with no
# extra arguments. To build it by hand, use the flake (nix build),
# or the same way without flakes:
#   nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
{ lib, stdenv, makeWrapper, wrapGAppsHook3, gobject-introspection
, python3, gtk3, glib, gsettings-desktop-schemas, at-spi2-core
, libcanberra-gtk3 }:

let
  python = python3.withPackages (ps: [ ps.pygobject3 ]);
in
stdenv.mkDerivation {
  pname = "sona-irc";
  version = "0.2";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./sona-irc
      ./sona-irc.desktop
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

  # The program lives in share/, with a plain wrapper in bin/.
  installPhase = ''
    mkdir -p $out/bin $out/share/sona-irc $out/share/applications
    cp sona-irc README.txt README.md LICENSE $out/share/sona-irc/
    chmod +x $out/share/sona-irc/sona-irc
    cp sona-irc.desktop $out/share/applications/
    makeWrapper ${python}/bin/python3 $out/bin/sona-irc \
      --add-flags "$out/share/sona-irc/sona-irc"
  '';

  # The wrapper needs Gtk's typelibs and the message sound player.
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

  # The program's own checks. --self-test runs without Gtk or a display.
  doInstallCheck = true;
  installCheckPhase = ''
    $out/bin/sona-irc --self-test
  '';

  meta = with lib; {
    description = "IRC in a window made for screen readers";
    homepage = "https://github.com/sethmhur/sona-irc";
    license = licenses.agpl3Only;
    mainProgram = "sona-irc";
    platforms = platforms.linux;
  };
}
