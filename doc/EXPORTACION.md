# Exportación y publicación (Laboratorio 14)

## Plantillas
Godot 4.7.1 → *Editor → Administrar plantillas de exportación*. Se instalaron las
plantillas **Windows x86_64** (`windows_release_x86_64.exe`, `windows_debug_x86_64.exe`) y **Web**
(`web_nothreads_release.zip`, etc.) en `~/.local/share/godot/export_templates/4.7.1.stable/`.

## Windows Desktop (`export_presets.cfg`, preset 1)
| Opción | Valor |
|---|---|
| Ruta | `build/windows/DetectorFatigaCognitiva.exe` |
| `binary_format/embed_pck` | `true` (un solo `.exe`, sin `.pck` aparte) |
| `binary_format/architecture` | `x86_64` |
| Icono | `res://src/assets/ui/icon_app.ico` (`application/modify_resources=true`) |
| Producto / empresa / versión | Detector de Fatiga Cognitiva · Universidad Antonio Nariño · 1.0.0.0 |
| Excluidos | `tools/*, tests/*, addons/gdUnit4/*, reports/*, doc/*` |
| Depuración | Exportado **sin** "Export With Debug" (`--export-release`) |

```bash
godot --headless --path . --export-release "Windows Desktop" build/windows/DetectorFatigaCognitiva.exe
```

## Web (preset 0)
| Opción | Valor |
|---|---|
| Ruta | `build/web/index.html` |
| `variant/thread_support` | `false` |
| Cabeceras de aislamiento de origen | desactivadas (`progressive_web_app/ensure_cross_origin_isolation_headers=false`) |
| Depuración | sin depuración |

```bash
godot --headless --path . --export-release "Web" build/web/index.html
cd build/web && zip -r ../DetectorFatigaCognitiva-web.zip .   # index.html queda en la raíz del ZIP
```

## Verificación de las versiones exportadas
* **Web:** servidor local + Chromium: carga el menú, se abre *Cámaras de descanso* con clic y
  los shaders se dibujan; consola sin errores.
* **Windows:** el `.exe` contiene el paquete del juego; el mismo paquete se ejecutó con el motor
  (`--main-pack DetectorFatigaCognitiva.exe`) y arrancó MainApp, GlobalManager y el menú. La prueba
  final se hace abriendo el `.exe` en Windows (doble clic).

## itch.io
1. *Upload new project*. Título: `Producción de Videojuegos, 2026-II, July Tatiana Ariza Peña, Vertical Slice 1`.
2. *Kind of project*: **HTML**. Subir `DetectorFatigaCognitiva-web.zip` y marcar *This file will be played in the browser*.
3. Tamaño del área de juego: **1152 × 648**, con botón de pantalla completa.
4. Visibilidad **Draft** → copiar la **Secret URL** → probarla en una ventana de incógnito.
5. (Opcional) subir también el `.exe` de Windows como descarga.
