# Registro de Decisión de Arquitectura (ADR)

## ADR-010: Shaders 2D sincronizados con la FSM (Laboratorio 12)

* **Estado:** Aprobado
* **Fecha:** 2026-11-27
* **Autor:** July Tatiana Ariza Peña

### Contexto
El jugador necesitaba saber qué taza puede tocar y cuál se está infusionando, sin agregar más texto a la pantalla.

### Decisión
* Shaders en `src/shaders/`: `cup_outline`, `cup_heat`, `station_glow` y `camera_feed`.
* Contorno en un sprite auxiliar (`OutlineSprite`) y calor en el sprite original: dos materiales
  independientes en lugar de un shader combinado.
* `_refresh_effects()` asigna o retira los materiales según el estado; no se creó otra máquina de estados.
* Las animaciones dependen de `TIME` en la GPU: GDScript no actualiza parámetros cada fotograma.

### Consecuencias
* **Positivas:** efectos parametrizables desde el Inspector; la lógica del juego no cambia.
* **Negativas / Costos:** el contorno es una aproximación por muestreo; cada material tiene costo de GPU
  (muestras de textura por fragmento).
