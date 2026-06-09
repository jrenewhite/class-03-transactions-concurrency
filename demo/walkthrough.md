# Walkthrough de la sesión

## Objetivo

Usar TiendaBrava para mostrar esta secuencia:

```txt
regla de negocio
-> estado válido
-> operación crítica
-> transacción
-> concurrencia
```

## Antes de empezar

Si ya estás dentro del devcontainer:

```bash
connection-info
```

Si estás fuera del devcontainer:

```bash
./scripts/session.sh up
```

## Paso 1 - Lee el escenario

Abre:

- `demo/scenario.md`

Haz que el grupo identifique qué cosas pueden quedar inconsistentes.

## Paso 2 - Explica la operación sin transacción

Usa esta historia:

1. el pago se confirma
2. el pedido sigue pendiente
3. el inventario ya bajó
4. el envío no quedó preparado

La idea es mostrar una operación a medias.

## Paso 3 - Muestra rollback conceptual

Explica:

- si algo falla en medio, no queremos confirmar un estado roto
- a veces lo correcto es deshacer

## Paso 4 - Muestra commit exitoso

Ahora usa la versión correcta:

1. registrar pago
2. actualizar pedido
3. descontar inventario
4. preparar envío
5. confirmar cambios

## Paso 5 - Introduce concurrencia

Plantea el caso:

- solo queda 1 unidad
- dos usuarios intentan comprarla al mismo tiempo

La pregunta es:

```txt
¿Qué recurso compartido están tocando ambos?
```

## Paso 6 - Puente a actividades

- `class-activity-01`: qué debe confirmarse junto
- `class-activity-02`: qué puede salir mal cuando dos operaciones compiten
- `home-activity`: diseñar una operación segura
