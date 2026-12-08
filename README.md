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

La plataforma Android se ha reconstruido con el identificador original
`com.miiina.xp_and_initiative_tracker`. No se ha verificado la compatibilidad
de los datos de la app anterior: prueba primero en un dispositivo de prueba y
conserva cualquier respaldo antes de actualizar.

Para generar el bundle Android, configura `android/key.properties` con
`storeFile`, `storePassword`, `keyAlias` y `keyPassword` y ejecuta
`flutter build appbundle --release --build-name 1.1.5 --build-number 11`.
El código debe incrementarse para cada subida posterior a Google Play.
No compartas ni subas el almacén de claves o sus contraseñas; conserva una
copia segura de ambos. Si se perdió la clave anterior y la app usa Play App
Signing, solicita en Play Console el restablecimiento de la clave de subida
con el certificado público de la nueva clave antes de publicar el bundle.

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
firmados por defecto ni notarizados, por lo que el sistema operativo puede
mostrar advertencias.

### Firma de Windows con SignPath

El flujo de escritorio está preparado para firmar el ejecutable de la app
antes de crear el instalador y luego firmar el propio instalador. Está
desactivado hasta configurar SignPath; mientras tanto Windows sigue sin firmar.

1. Solicita acceso en [SignPath Foundation](https://signpath.org/apply) y
   configura un proyecto con GitHub.com como sistema de compilación confiable.
   La aceptación depende de sus [condiciones](https://signpath.org/terms.html).
   Hay que revisar las condiciones de los contenidos y dependencias incluidos.
2. En SignPath, crea dos configuraciones de artefacto para los ZIP generados
   por GitHub Actions: una para firmar `xp_and_initiative_tracker.exe` y otra
   para `xp-initiative-tracker-windows-x64.exe`. Aplica las restricciones de
   metadatos de producto y versión requeridas por SignPath y verifica ambas
   configuraciones con muestras reales. No se deben firmar DLL de terceros con
   el certificado de la Foundation.
3. En **Settings > Secrets and variables > Actions** de este repositorio,
   añade el secreto `SIGNPATH_API_TOKEN` y las variables
   `SIGNPATH_ORGANIZATION_ID`, `SIGNPATH_PROJECT_SLUG`,
   `SIGNPATH_POLICY_SLUG`, `SIGNPATH_EXE_ARTIFACT_SLUG` y
   `SIGNPATH_INSTALLER_ARTIFACT_SLUG`. Usa los valores correspondientes de
   SignPath y no compartas ni subas el token.
4. Solo cuando el proyecto esté aprobado y configurado, añade la variable
   `SIGNPATH_ENABLED` con el valor `true`. El flujo solicitará la aprobación
   de ambas firmas (hasta tres horas por solicitud y seis horas para todo el
   trabajo) y comprobará cada una. Si falta configuración o falla la firma, no
   se publica el release de escritorio.

Completa antes los demás requisitos de SignPath. La firma de macOS y su
notarización requieren configuración de Apple aparte; Linux, Android y la web
no usan esta integración.

Tras publicar una release, el mismo flujo ejecuta las pruebas, compila la web
y la despliega en GitHub Pages. En los ajustes del repositorio, selecciona
**Settings > Pages > Build and deployment > Source > GitHub Actions**. La URL
prevista es `https://miiina1527.github.io/XP_and_Initiative_Tracker/`. Las
versiones preliminares también se publican. Para evitar un retroceso, el
despliegue falla si la versión ya no coincide con la de `main`.
Con la firma activada, un fallo en el release de escritorio también impide
el despliegue automático de Pages; `pages_only` sigue disponible.
En el entorno `github-pages`, permite la rama `main` y las etiquetas `v*`
para que los despliegues por etiqueta no queden bloqueados.
Para publicar o repetir manualmente la versión actual sin crear otra release,
ejecuta **Desktop release** desde Actions con una etiqueta existente de esa
versión y activa `pages_only`. Esto publica el contenido actual de `main`.

Al cambiar de dominio, los datos del navegador no se trasladan automáticamente.
Exporta una copia JSON desde la web anterior antes de importar en Pages. Esta
versión es una reconstrucción y la compatibilidad con los datos anteriores no
está verificada; conserva el respaldo original.

## Code signing policy

El acceso a la firma de código aún no está aprobado. Si se aprueba:
Free code signing provided by [SignPath.io](https://about.signpath.io),
certificate by [SignPath Foundation](https://signpath.org). Hasta entonces,
los releases de Windows no están firmados mediante SignPath.

- Autora y responsable de cambios: [Miiina1527](https://github.com/Miiina1527).
- Revisora de contribuciones: [Miiina1527](https://github.com/Miiina1527).
- Aprobadora de cada solicitud de firma: [Miiina1527](https://github.com/Miiina1527).

### Privacidad

La aplicación guarda localmente las campañas y los datos introducidos; no
requiere una cuenta ni ofrece sincronización con servidores del proyecto.
Los respaldos exportados se guardan donde elija la persona usuaria. Los
servicios del dispositivo y cualquier servicio externo elegido para guardar o
compartir archivos pueden tratar información según sus propias políticas.
GitHub aloja las descargas y puede tratar información técnica conforme a su
[declaración de privacidad](https://docs.github.com/es/site-policy/privacy-policies/github-general-privacy-statement).
No se ha completado una auditoría de privacidad de todas las dependencias.

## Créditos y licencias

El código propio se distribuye bajo la [licencia MIT](LICENSE). Las licencias y
derechos de los recursos y componentes de terceros se mantienen por separado.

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
