# Producción de Videojuegos - Sistemas Interactivos 2026
**Universidad Antonio Nariño (UAN)**  
**Facultad de Ingeniería de Sistemas y Computación**  

## 📝 Descripción del Proyecto
Este repositorio aloja **Detector de Fatiga Cognitiva**, una aplicación interactiva de autoevaluación psicológica desarrollada durante el semestre académico 2026-2. El usuario responde un breve cuestionario de varias preguntas (escala 0-10) sobre concentración, cansancio mental y errores por falta de atención; la aplicación calcula un índice total y lo clasifica en un nivel de alerta (Bajo, Moderado, Alto o Crítico). El sistema está configurado bajo buenas prácticas de ingeniería de software en Godot Engine, con navegación completamente desacoplada mediante un Event Bus global.

## 🎮 Cómo se juega (Sprints 2 y 3)
1. **Enfoque Rush** (minijuego): mueve la lente con flechas / A-D / mouse. Atrapa las ideas (círculo
   amarillo), esquiva los distractores (rombo rojo) y recoge pausas activas (hexágono verde). Llega a
   200 puntos en 45 s para ganar un **cupón** (1 a 3 estrellas según tiempo y vidas). Esc o P pausa.
2. **Tienda de Bienestar**: compra un plan de descanso; la factura aplica tu mejor cupón.
3. **Arma tu Kit Anti-Fatiga**: elige bebida, snack y actividad de un catálogo generado desde
   `Resource`; la factura del kit también acepta cupones.
4. **Más minijuegos** (menú → "Más minijuegos"): **Atrapa la Energía** (físicas 2D: mueve la canasta
   con A/D o flechas y recoge 8 recursos que caen y rebotan) e **Infusión Rush** (clic para calentar
   la taza, arrástrala a una estación, espera la infusión y llévala a la bandeja; 4 entregas en 90 s).
   Cada uno permite 3 intentos por sesión.
5. En **Infusión Rush** un ayudante autónomo (robot con barra de energía) busca tazas frías o en infusión
   y las acelera; las tazas muestran un contorno al pasar el puntero y ondulan por el calor.
6. **Cámaras de descanso** (menú): tres cámaras que recorren solas sus habitaciones; botones CAM 01-03.
7. Los cupones y las compras se guardan en `user://save_data.json` (IndexedDB en la versión Web).

## 📂 Estructura de Directorios del Repositorio
```
src/
├── core/            event_bus.gd, global_manager.gd (cupones, compras, kit), main_app, format_util.gd
├── data/            wellness_item_data.gd, wellness_database.gd, items/*.tres, wellness_catalog.tres  (Lab 9)
├── scenes/
│   ├── menu/        Menú principal (fondo TextureRect, 3 secciones)
│   ├── simulation/  Evaluación de fatiga (FSM, Lab 6)
│   ├── history/     Historial persistente de evaluaciones
│   ├── minigame/    Enfoque Rush: focus_rush.tscn, focus_play_area.gd, focus_rush_rules.gd  (Lab 7)
│   ├── gamification/ game_hub.tscn · catch_energy/ (Lab 5: físicas) · infusion_rush/ (Lab 6: FSM, Lab 11: ayudante)
│   ├── cameras/      Cámaras de descanso: camera_world.tscn, security_cameras.tscn (Lab 13)
src/shaders/         cup_outline, cup_heat, station_glow, camera_feed (Lab 12)
labs/                Proyecto independiente del Lab 13 (SecurityCameraSystem)
│   ├── coupon/      coupon_event.tscn: cupón obtenido / mis cupones  (Lab 7)
│   ├── shop/        buy_panel, purchase_invoice (Lab 7-8) · *_interactive (Lab 9)
│   ├── config/  credits/
├── components/      navigation/button_nav · kit/kit_composition  (Lab 9)
└── assets/          ui/ui_theme.tres (Lab 8), fonts/, icons/, items/
tests/               Suites GdUnit4 (Lab 10)
tools/               Prueba de sistema, sesión de depuración, contraste WCAG, scripts de GitHub
doc/                 ADR-001..011, EXPORTACION.md, ACCESIBILIDAD.md, PUBLICACION_ITCH.md, qa/ (issues y evidencias)
```

## 📚 Laboratorios publicados
**Repositorio:** https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos

Cada laboratorio está en su propia rama y tiene una etiqueta con su versión final.

| Laboratorio | Rama | Etiqueta | Documentos principales |
|---|---|---|---|
| 2 · Escenas, nodos y co-localización | [`lab-2`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-2) | [`lab-2-v1.0`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/releases/tag/lab-2-v1.0) | README.md, ADR-001 |
| 3-4 · Event Bus, GlobalManager y ButtonNav | [`main` (Lab 4)](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-4-final) | [`lab-4-final`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/releases/tag/lab-4-final) | ADR-002, ADR-003, ADR-004 |
| 5-6 · Entrada del usuario, físicas, FSM y animaciones (minijuegos de físicas y de FSM completos en `main`) | [`lab-6`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-6) | [`lab-6-final`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/releases/tag/lab-6-final) | ADR-005, `doc/diagrams/fsm-evaluacion.md` |
| 7 · Vertical Slice, persistencia y Web | [`lab-7`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-7) | [`lab-7-final`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/releases/tag/lab-7-final) | DEVLOG.md, `doc/PUBLICACION_ITCH.md` |
| 8 · UI/UX y accesibilidad | [`lab-8`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-8) | [`lab-8-final`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/releases/tag/lab-8-final) | USER_FEEDBACK.md, BACKLOG.md, `doc/ACCESIBILIDAD.md` |
| 9 · Resources y UI dinámica | [`lab-9`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-9) | [`lab-9-final`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/releases/tag/lab-9-final) | ADR-006.md |
| 10 · Depuración, pruebas y QA | [`lab-10`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-10) | [`lab-10-final`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/releases/tag/lab-10-final) · [`v0.9.0-beta`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/releases/tag/v0.9.0-beta) | registro_depuracion.md, TEST_REPORT.md, `doc/qa/ISSUES.md` |
| 11 · Agente autónomo con FSM | [`lab-11`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-11) | `lab-11-final` | ADR-009, `infusion_helper.gd` |
| 12 · Shaders 2D | [`lab-12`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-12) | `lab-12-final` | ADR-010, `src/shaders/` |
| 13 · Cámaras | [`lab-13`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-13) | `lab-13-final` | ADR-011, `src/scenes/cameras/`, `labs/lab-13-security-camera-system/` |
| 14 · Exportación Windows y Web | [`lab-14`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/lab-14) | `lab-14-final` | `doc/EXPORTACION.md`, `export_presets.cfg` |
| **Entrega final (guías 1 a 14 integradas)** | [`main`](https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos/tree/main) | `v1.0.0` | Ejecutable Windows y versión Web |

Para descargar un laboratorio concreto:
```bash
git clone https://github.com/JulyTAriza/Proyecto-Interactivo_Produccion_Videojuegos.git
cd Proyecto-Interactivo_Produccion_Videojuegos
git switch lab-9        # o lab-6, lab-7, lab-8, lab-10
```

## 🧪 Pruebas
```bash
export GODOT_BIN=/ruta/a/godot
addons/gdUnit4/runtest.sh --headless --ignoreHeadlessMode -a res://tests   # 49 pruebas GdUnit4
tools/run_system_test.sh                                                    # prueba de sistema SIS-01
python3 tools/contrast_check.py                                             # contraste WCAG del Theme
```

## 🧩 Arquitectura de Navegación Desacoplada
La navegación entre pantallas ya **no** usa llamadas directas y acopladas
(`get_tree().change_scene_to_file()`). En su lugar, se implementa un
**Event Bus global (Autoload `EventBus`)** que centraliza la comunicación
mediante el patrón Observer. Cada panel emite `navigation_requested(ruta,
discard_previous)` a través de una instancia del componente reutilizable
**`ButtonNav`**, y `MainApp` es el único responsable de instanciar/liberar
escenas y de mantener la pila `navigation_history`. Esta decisión está
documentada en
[`doc/adr/ADR-002-uso-de-event-bus.md`](doc/adr/ADR-002-uso-de-event-bus.md).

## 🌐 Estado Global Centralizado (GlobalManager)
El índice de fatiga cognitiva (perfil base + síntomas marcados) se
gestiona en un `Dictionary` dentro del Autoload **`GlobalManager`**,
completamente desacoplado de la GUI. Los paneles solo emiten intenciones
(`base_selected`, `item_added`) al `EventBus`; `GlobalManager` recalcula
el total y notifica `total_changed`, al cual la interfaz se suscribe de
forma pasiva. Detalle completo en
[`doc/adr/ADR-003-global-manager-button-nav.md`](doc/adr/ADR-003-global-manager-button-nav.md).

Los tres Registros de Decisión Arquitectónica (ADR) **exigidos por el
Sprint 1** son:
1. [`ADR-001-patron-colocacion.md`](doc/adr/ADR-001-patron-colocacion.md)
2. [`ADR-002-uso-de-event-bus.md`](doc/adr/ADR-002-uso-de-event-bus.md)
3. [`ADR-003-global-manager-button-nav.md`](doc/adr/ADR-003-global-manager-button-nav.md)

## 💾 Persistencia entre sesiones (mejora adicional, fuera del alcance mínimo)
Más allá de lo pedido en la rúbrica, `GlobalManager` también persiste su
estado en disco (`user://fatiga_estado.json`) y mantiene un historial de
evaluaciones guardadas (`user://fatiga_historial.json`), consultable desde
la pantalla adicional `HistoryPanel`. Esto significa que cerrar y volver a
abrir la aplicación **no** borra el progreso ni los resultados anteriores.
Detalle completo, incluyendo por qué se documenta aparte de los 3 ADR
oficiales, en
[`doc/adr/ADR-004-persistencia-historial.md`](doc/adr/ADR-004-persistencia-historial.md).

Consulta también [`CHANGELOG.md`](CHANGELOG.md) para el historial de
versiones y [`DEVLOG.md`](DEVLOG.md) para la bitácora técnica completa.

## ⚙️ Tecnologías Utilizadas
* **Engine:** Godot Engine 4.7.1 (Renderizador: *Compatibility* para portabilidad web)
* **Pruebas:** GdUnit4 6.2.3
* **Fuente:** Atkinson Hyperlegible (OFL)
* **Lenguaje:** GDScript 2.0 (Tipado estricto)
* **Versionamiento:** Git / GitHub para control de configuraciones
## 🎨 Personalización del Proyecto.

El nombre, la descripción y el ícono del proyecto se configuraron desde el panel interno de Godot Engine, siguiendo la ruta:

**Project > Project Settings > Application > Config**

Dentro de esa sección se editaron los siguientes campos:

* **Name:** Nombre visible del proyecto.
* **Description:** Breve descripción del propósito del sistema interactivo.
* **Icon:** Imagen personalizada (ubicada en `src/assets/ui/`)

## 👨‍💻 Autor
* **Nombre:** [July Tatiana Ariza]
* **Código Estudiantil:** [12242612877]
* **Programa:** Ingeniería de Software
