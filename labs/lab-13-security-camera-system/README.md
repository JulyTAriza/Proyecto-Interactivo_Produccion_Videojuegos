# SecurityCameraSystem — Laboratorio 13 (proyecto independiente)

La guía pide hacer este laboratorio en un proyecto nuevo. Esta carpeta es ese proyecto:
ábrala en Godot 4.7.1 con *Importar* → `project.godot`.

* Viewport de referencia: 960 × 540.
* `main.tscn`: `RoomA`, `RoomB` (y `RoomC`, reto 2) con fondos de 1920 × 960 lado a lado; cada una con su `Camera2D`.
* `main.gd`: Tweens en bucle (`set_loops`) creados una sola vez en `_ready()` y botones CAM 01/02/03 en un `CanvasLayer`.
* Los fondos se generaron por código (Python + Pillow) con la ambientación que pide la guía.

El mismo sistema está integrado en el juego principal: menú → **Cámaras de descanso**
(`src/scenes/cameras/`), dentro de un `SubViewport` y con el shader `camera_feed.gdshader`.
