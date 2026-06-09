# Del dominio a la operación crítica

## Regla de negocio

Una regla como:

```txt
No enviar un pedido sin pago confirmado.
```

implica que no todos los estados del sistema son válidos.

## Estado válido

Ejemplo de secuencia válida:

```txt
pedido creado
-> pago confirmado
-> inventario descontado
-> envío preparado
```

## Estado inválido

Ejemplo:

```txt
pago confirmado
-> pedido sigue pendiente
-> inventario ya cambió
```

## Operación crítica

La operación crítica no es solo “guardar un dato”.

Es una unidad de trabajo donde varios cambios deben mantenerse consistentes.

## Riesgo de concurrencia

Si dos usuarios intentan comprar la última unidad, el problema ya no es solo la lógica del negocio.

También aparece el riesgo de que dos operaciones compitan por el mismo recurso.
