# Aplicaciones web de Yeti (yetiwebapps)

Convierte sitios web en aplicaciones del menú de Yeti Linux: cada sitio abre en su propia ventana, con su icono y, si quieres, con un perfil de navegador aislado.

Es una adaptación para [Yeti Linux](https://luckytoshine.github.io/yetilinux/) (NixOS + KDE Plasma 6) de [Web App Manager](https://github.com/linuxmint/webapp-manager) de Linux Mint, versión 1.4.9. Todo el mérito del programa original es del equipo de Linux Mint. Licencia GPLv3 o posterior (ver `LICENSE`).

*English below.*

## Instalar en Yeti Linux

En `configuration.nix`:

```nix
environment.systemPackages = [ (import /ruta/a/yetiwebapps { inherit pkgs; }) ];
```

Compilar y probar sin instalar:

```sh
nix-build                              # -> ./result/bin/yetiwebapps
./result/bin/yetiwebapps               # en español (predeterminado)
LANGUAGE=en ./result/bin/yetiwebapps   # en inglés
```

Navegadores compatibles en Yeti: Firefox y Chromium (también Brave, LibreWolf, Falkon y otros si están instalados). El programa los busca en el `PATH`, no solo en `/usr/bin`.

## Importante en las aulas

Las aplicaciones web se guardan en la carpeta personal (`~/.local/share/applications` y `~/.local/share/ice`). La sesión `student` vive en RAM (tmpfs), así que **las aplicaciones web creadas por un alumno se borran al cerrar sesión**. Para que duren, créalas con una cuenta con carpeta personal persistente.

La sugerencia de iconos funciona sin Internet: usa la lista de dominios incluida en el paquete. Descargar el favicon de un sitio sí necesita conexión.

## Preguntas frecuentes

- **¿Cómo vuelvo atrás sin botones de navegación?** Clic derecho en una zona vacía de la página: el menú contextual tiene Atrás y Adelante. También puedes activar la barra de navegación al crear la aplicación (solo Firefox).
- **¿Cómo abro un enlace en mi navegador principal?** En Firefox los enlaces se abren dentro de la aplicación web; clic derecho, `Copiar enlace` y pégalo en el navegador. Chromium abre los enlaces externos en el navegador principal.
- **¿Pestañas en Firefox?** <kbd>Ctrl</kbd>+<kbd>Tab</kbd> cambia de pestaña, <kbd>Ctrl</kbd>+<kbd>T</kbd> abre una, <kbd>Ctrl</kbd>+<kbd>W</kbd> la cierra.
- **¿Extensiones (bloqueador de anuncios)?** Firefox: pulsa <kbd>Alt</kbd> y ve a `Herramientas > Complementos y temas`. Chromium: <kbd>Ctrl</kbd>+<kbd>N</kbd> y abre https://chrome.google.com/webstore/category/extensions.

---

# Yeti Web Apps (English)

Turns websites into Yeti Linux menu apps that open in their own window. A Yeti Linux (NixOS + KDE Plasma 6) adaptation of Linux Mint's [Web App Manager](https://github.com/linuxmint/webapp-manager) 1.4.9; credit for the original program goes to the Linux Mint team. GPLv3 or later.

- Build: `nix-build`, run `./result/bin/yetiwebapps`. Spanish is the default; run with `LANGUAGE=en` for English.
- Install: add `(import /path/to/yetiwebapps { inherit pkgs; })` to `environment.systemPackages`.
- Browsers are found through `PATH`, so NixOS installs (no `/usr/bin`) work.
- Web apps live in `~/.local/share/applications` and `~/.local/share/ice`. The `student` home is tmpfs, so a student's web apps disappear at logout.
- Icon guessing works offline (bundled public suffix list); downloading a favicon needs a connection.

## Changes from upstream

- Name, binary (`yetiwebapps`), application id `io.github.LuckyToShine.yetiwebapps`, About link, KDE Plasma 6 desktop file.
- Browser detection through `PATH`; one entry per browser binary (`chromium` and `chromium-browser` count once).
- Firefox profile template copied writable (the Nix store is read-only).
- `tldextract` never goes online.
- `get_webapps` about 2x faster (translated "Web App" string looked up once).
- The internal GSettings schema id `org.x.webapp-manager`, gettext domain `webapp-manager` and icon name `webapp-manager` are kept, so upstream translations keep working.
