# Un regalo para ti ♡

Web de cumpleaños adaptable a celulares. Incluye 11 capítulos, ilustraciones vectoriales originales, caja animada, confeti, deslizamiento táctil, navegación con botones y música instrumental original sintetizada en el navegador. No necesita bibliotecas externas. La sorpresa final carga seis PNG transparentes de PokéAPI por internet si no se han descargado localmente.

## Publicar en GitHub Pages

1. Crea un repositorio público en GitHub, por ejemplo `feliz-cumple`.
2. Sube `index.html` a la raíz del repositorio (no dentro de una carpeta). Puedes subir también este README.
3. En el repositorio, abre Settings → Pages.
4. En Build and deployment, selecciona Deploy from a branch, rama `main` y carpeta `/ (root)`. Guarda.
5. GitHub mostrará la URL cuando termine de publicar. Compártela con tu amiga.

Aviso: una web pública puede ser visitada por cualquiera que tenga su enlace. Incluye el alias MOA y recuerdos personales, pero no fotos reales. Si prefieres mantener el mensaje privado, no lo publiques en un repositorio público.

## Personalizar

La introducción y la firma final muestran MOA. La séptima tarjeta muestra los nombres MOA y PAN e incluye una arena ilustrada inspirada en Pokémon Unite, con aros de gol, energía Aeos y una Poké Ball.

- Abre `index.html` con un editor de texto (por ejemplo VS Code). Busca `const chapters` para editar los textos.
- El cerdito con gorra representa a MOA; la conejita es un personaje provisional para la cumpleañera.
- Busca `const melody` para cambiar la melodía instrumental original o reemplaza las funciones de música por tu propio archivo de audio con permiso de uso.
- La música se intenta activar con el toque sobre el regalo, debido a las restricciones de reproducción automática de los móviles. También puede encenderse o apagarse con el botón superior.
- Para probar localmente, abre `index.html` en tu navegador.

## Sorpresa final Pokémon

Tras el capítulo 11, pulsa «Sorpresa final». Los seis personajes tienen cartelitos independientes, animación escalonada, y confeti.

La página usa primero `assets/pokemon/ID.png` y, si no existe, las imágenes públicas del repositorio PokéAPI (con una segunda fuente CDN de respaldo). En este ZIP no se han podido incluir los seis archivos binarios por un bloqueo de red del entorno de creación. La web funciona directamente con internet; los mensajes siguen visibles si no se cargan las imágenes.

### Opcional: alojar los PNG en tu propio GitHub

En Windows, abre PowerShell en la carpeta descomprimida y ejecuta `powershell -ExecutionPolicy Bypass -File .\descargar-pokemon.ps1`. En macOS/Linux, ejecuta `python3 descargar-pokemon.py`. Después sube `index.html` y la carpeta `assets` a tu repositorio. Los scripts descargan los seis PNG originales y no modifican el HTML.

Fuente de imágenes: https://github.com/PokeAPI/sprites — Pokémon y sus personajes pertenecen a sus respectivos titulares. Proyecto personal de fans, no oficial.

## Versión móvil reforzada

- Márgenes seguros para iPhone con notch, scroll vertical natural, botones de 48 px y texto legible.
- Navegación táctil con cancelación de gestos, animaciones ligeras, respeto a movimiento reducido y música que evita acumulación de notas tras bloquear el teléfono.
- Carga anticipada de los Pokémon al comenzar la historia; varias fuentes de respaldo. Para máxima fiabilidad, ejecuta el script de descarga antes de subir la carpeta assets a GitHub.
- Abre el enlace de GitHub Pages en Safari o Chrome (no en un visor de archivos ni en una vista previa de mensajería). Pulsa el regalo para iniciar el audio; si el móvil lo bloquea, usa el botón Música.
- No se ha probado en un iPhone o Android físico: las pruebas automatizadas son de navegador.
