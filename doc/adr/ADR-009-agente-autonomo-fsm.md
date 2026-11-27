# Registro de Decisión de Arquitectura (ADR)

## ADR-009: Agente autónomo basado en reglas y FSM (Laboratorio 11)

* **Estado:** Aprobado
* **Fecha:** 2026-11-27
* **Autor:** July Tatiana Ariza Peña

### Contexto
Infusión Rush necesitaba un ayudante que actuara sin órdenes del jugador. La lógica para acelerar una
taza estaba escrita dentro de los `process_*` de `cup.gd` y dependía del mouse.

### Decisión
* El ayudante es una escena propia (`InfusionHelper.tscn`) con su FSM (`BUSCANDO`, `MOVIENDOSE`,
  `INTERACTUANDO`, `SIN_ENERGIA`), un `RayCast2D` como sensor y una barra de energía.
* La acción de la taza se extrae a `handle_click()` y se expone `interact_agent()`; jugador y agente
  usan la misma lógica.
* Las tazas usan la capa de colisión 2 y el rayo solo consulta esa capa.

### Consecuencias
* **Positivas:** percepción, decisión y acción separadas; se pueden crear más agentes o cambiar las
  reglas sin tocar el movimiento; la interfaz programática sirve para pruebas de integración.
* **Negativas / Costos:** más estados por mantener; el rayo solo ve en una dirección a la vez.
