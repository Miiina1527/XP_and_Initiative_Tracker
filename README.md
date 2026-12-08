# XP & Initiative Tracker

Aplicación Flutter para gestionar campañas y encuentros de juegos de rol de
mesa. Reúne seguimiento de iniciativa, personajes, adversarios y experiencia
para Pathfinder 2e y D&D 5e (reglas de 2014), además de herramientas para
Daggerheart.

## Funcionalidad

- Campañas independientes con jugadores, adversarios y datos personalizados.
- Iniciativa, turnos, puntos de vida y condiciones con duración en rondas.
- En Pathfinder 2e, experiencia según la diferencia entre el nivel del grupo y
  el de los adversarios; presupuestos de dificultad ajustados al tamaño del
  grupo. Si no es posible calcular la experiencia, se puede introducir
  manualmente. Los encuentros triviales no dan experiencia por defecto.
- En D&D 5e, reparto de la experiencia base y estimación de dificultad usando
  el multiplicador del encuentro.
- En Daggerheart, encuentros sin iniciativa, daño, armadura, estrés, dados de
  dualidad, hitos y referencia para la dirección de juego. Los umbrales de
  personajes y adversarios personalizados se introducen manualmente; las
  habilidades especiales y las decisiones adicionales de progresión se
  resuelven fuera de la automatización.
- Bestiarios integrados y adversarios personalizados. En Daggerheart se pueden
  agrupar adversarios en un buffer persistente por campaña.
- Interfaz traducida a alemán, español, francés, inglés, italiano y japonés.

## Diseño técnico

La aplicación utiliza Flutter y Dart. `lib/main.dart` inicializa localización,
adaptadores y cajas Hive antes de crear el árbol de widgets. Riverpod gestiona
el estado de aplicación; Hive guarda datos localmente, con cajas separadas por
campaña. Las pantallas están en `lib/screens`, los modelos y adaptadores Hive en
`lib/models`, los proveedores en `lib/providers` y los componentes reutilizables
en `lib/widgets`. La lógica de reglas y acceso a catálogos está en `lib/utils`.

Los catálogos JSON incluidos en `assets/data` se cargan bajo demanda y se
mantienen en memoria durante la sesión. Las traducciones viven en
`assets/translations`; las fuentes japonesas se cargan cuando se selecciona ese
idioma. Los adaptadores `*.g.dart` forman parte del código fuente necesario
para leer los modelos persistidos: los identificadores y campos Hive deben
mantenerse compatibles al evolucionar el esquema.

En web, la selección de campañas ofrece exportación e importación JSON de los
datos locales. La importación sustituye los datos tras confirmación e intenta
restaurar la copia anterior si se interrumpe. Esta interfaz de respaldo no
está disponible en escritorio. Los datos web dependen del origen del navegador
(dominio y puerto).

## Alcance y datos

Esta versión es una reconstrucción parcial a partir de código y recursos
recuperados, no el código fuente original completo del despliegue 1.1.5. No se
ha verificado la compatibilidad con los datos del despliegue posterior: conserva
una copia de seguridad antes de intentar migrarlos.

El catálogo de D&D conserva textos recuperados basados en el
[SRD 5.1](https://www.dndbeyond.com/srd); se contrastaron atributos, CA y PV de
312 fichas y la XP de 270. Quedan 15 fichas sin verificar contra el SRD. Para
Daggerheart se contrastaron dificultad, umbrales, PV y estrés de 264
adversarios con el [SRD 2.0](https://www.daggerheart.com/srd/); los demás
campos no están verificados. El catálogo Pathfinder contiene 1985 criaturas y
no se ha contrastado íntegramente; no se deben asumir verificadas sus
estadísticas.

## Compilación y distribución

La configuración de dependencias está en `pubspec.yaml` y `pubspec.lock`. El
flujo de publicación usa Flutter 3.47.9 y compila en los sistemas de destino.
Las pruebas automatizadas de reglas, persistencia y widgets están en `test`.

Al cambiar `version` en `pubspec.yaml` y subir el cambio a `main`, GitHub
Actions compila y publica una release con instaladores para Windows x64,
Linux x64 (paquete Debian para Ubuntu 24.04 compatible) y macOS arm64/x64.
La etiqueta incluye la versión completa, por ejemplo
`1.1.5-recovery.1+1` corresponde a `v1.1.5-recovery.1+1`; también se genera
una release si solo cambia el número después de `+`. Las versiones
preliminares se marcan como prerelease. Cada versión debe ser única: el flujo
falla si su etiqueta ya apunta a otro commit o si la release ya existe.

También se puede subir una etiqueta `v<versión>` o ejecutar el flujo
manualmente con una etiqueta existente. Para compatibilidad, estas etiquetas
pueden omitir el sufijo de compilación `+...`. Los instaladores no están
firmados ni notarizados, por lo que el sistema operativo puede mostrar
advertencias.

Tras publicar una release, el mismo flujo ejecuta las pruebas, compila la web
y la despliega en GitHub Pages. En los ajustes del repositorio, selecciona
**Settings > Pages > Build and deployment > Source > GitHub Actions**. La URL
prevista es `https://miiina1527.github.io/XP_and_Initiative_Tracker/`. Las
versiones preliminares también se publican. Para evitar un retroceso, el
despliegue falla si la versión ya no coincide con la de `main`.
En el entorno `github-pages`, permite la rama `main` y las etiquetas `v*`
para que los despliegues por etiqueta no queden bloqueados.
Para publicar o repetir manualmente la versión actual sin crear otra release,
ejecuta **Desktop release** desde Actions con una etiqueta existente de esa
versión y activa `pages_only`. Esto publica el contenido actual de `main`.

Al cambiar de dominio, los datos del navegador no se trasladan automáticamente.
Exporta una copia JSON desde la web anterior antes de importar en Pages. Esta
versión es una reconstrucción y la compatibilidad con los datos anteriores no
está verificada; conserva el respaldo original.

## Créditos y licencias

Los catálogos y recursos recuperados pueden estar sujetos a licencias y
atribuciones independientes del código de la aplicación. Consulta las
condiciones de sus titulares antes de redistribuirlos.

Las fuentes Noto Serif JP incluyen copyright de Adobe (2017–2024) y se
distribuyen bajo la [SIL Open Font License 1.1](assets/fonts/OFL.txt).

This work includes material taken from the System Reference Document 5.1
("SRD 5.1") by Wizards of the Coast LLC and available at
https://dnd.wizards.com/resources/systems-reference-document. The SRD 5.1 is
licensed under the Creative Commons Attribution 4.0 International License
available at https://creativecommons.org/licenses/by/4.0/legalcode.

This product includes materials from the Daggerheart System Reference Document
2.0, © Critical Role, LLC, under the terms of the
[Darrington Press Community Gaming License](https://darringtonpress.com/license/).
The [SRD](https://www.daggerheart.com/srd/) material has been adapted for this
application; its prior modification history is unknown.
