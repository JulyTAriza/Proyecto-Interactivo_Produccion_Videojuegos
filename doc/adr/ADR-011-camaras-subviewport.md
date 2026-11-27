# Registro de Decisión de Arquitectura (ADR)

## ADR-011: Cámaras 2D dentro de un SubViewport (Laboratorio 13)

* **Estado:** Aprobado
* **Fecha:** 2026-11-27
* **Autor:** July Tatiana Ariza Peña

### Contexto
La guía 13 se desarrolla en un proyecto nuevo. Al integrar el sistema en el juego, una `Camera2D` del
viewport principal movería también los menús de `MainApp`.

### Decisión
* Se entrega el proyecto independiente (`labs/lab-13-security-camera-system/`, con `.gdignore`).
* En el juego, `camera_world.tscn` (mismo diseño) se muestra dentro de un `SubViewportContainer`.
* El zoom se calcula a partir del tamaño del viewport para conservar el encuadre de 960 × 540.

### Consecuencias
* **Positivas:** las cámaras no afectan al resto de la interfaz; el mismo mundo funciona en ambos proyectos.
* **Negativas / Costos:** un viewport adicional que renderizar.
