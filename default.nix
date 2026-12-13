# nix-build                        -> ./result/bin/yetiwebapps (Spanish by default)
# LANGUAGE=en ./result/bin/yetiwebapps -> English
{ pkgs ? import <nixpkgs> { } }:

let
  inherit (pkgs) lib;
  python = pkgs.python3.withPackages (ps: with ps; [ beautifulsoup4 pillow pygobject3 requests setproctitle tldextract ]);
in
pkgs.stdenv.mkDerivation rec {
  pname = "yetiwebapps";
  version = "1.4.9";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [ ./etc ./po ./usr ];
  };

  nativeBuildInputs = with pkgs; [ gettext glib gobject-introspection wrapGAppsHook3 ];
  buildInputs = with pkgs; [ gtk3 python xapp xapp-symbolic-icons ];

  # The program is a Python script: wrap the interpreter in postFixup instead.
  dontWrapGApps = true;

  buildPhase = ''
    runHook preBuild
    for po in po/*.po; do
      lang=''${po##*-}; lang=''${lang%.po}
      mkdir -p locale/$lang/LC_MESSAGES
      msgfmt -o locale/$lang/LC_MESSAGES/webapp-manager.mo $po
    done
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/lib $out/etc
    cp -r usr/lib/webapp-manager $out/lib/yetiwebapps
    rm -rf $out/lib/yetiwebapps/__pycache__
    cp -r usr/share $out/
    cp -r locale $out/share/
    cp -r etc/xdg $out/etc/
    substituteInPlace $out/lib/yetiwebapps/*.py --replace-fail /usr/share/ $out/share/
    substituteInPlace $out/lib/yetiwebapps/webapp-manager.py --replace-fail __DEB_VERSION__ ${version}
    glib-compile-schemas $out/share/glib-2.0/schemas
    runHook postInstall
  '';

  postFixup = ''
    makeWrapper ${python.interpreter} $out/bin/yetiwebapps \
      --add-flags $out/lib/yetiwebapps/webapp-manager.py \
      --set-default LANGUAGE es \
      --prefix XDG_DATA_DIRS : ${pkgs.xapp-symbolic-icons}/share \
      "''${gappsWrapperArgs[@]}"
  '';

  meta = {
    description = "Aplicaciones web de Yeti Linux: ejecuta sitios web como si fueran aplicaciones";
    homepage = "https://github.com/LuckyToShine/yetiwebapps";
    license = lib.licenses.gpl3Plus;
    mainProgram = "yetiwebapps";
    platforms = lib.platforms.linux;
  };
}
