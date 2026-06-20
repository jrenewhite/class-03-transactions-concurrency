# Reporte - Class Activity 02

## 1. ¿Cuál es el recurso compartido?

El recurso compartido es el **registro de stock (cantidad disponible)** del producto específico dentro de la entidad o tabla `inventory`.

## 2. ¿Qué inconsistencia podría ocurrir?

Un estado de **inventario negativo (-1)**. Esto significa que el sistema registra y cobra dos ventas exitosas en el software, pero en la realidad física el almacén solo tenía un artículo para entregar, rompiendo la consistencia del negocio.

## 3. ¿Por qué esto es un problema de concurrencia?

Porque el problema no es que los comandos estén mal escritos, sino que el Usuario B lee el dato antes de que el Usuario A termine de actualizarlo. Es una carrera donde el sistema no aísla las operaciones que tocan el mismo recurso al mismo tiempo.

## 4. ¿Qué tradeoff aparece al proteger este recurso?

Aparece el tradeoff entre **Consistencia vs. Rendimiento (Velocidad)**. Al meter un **LOCK** para asegurar que los datos sean 100% correctos (Consistencia), obligas a los usuarios a hacer fila. Si la tienda tuviera millones de personas comprando el mismo artículo al mismo tiempo, el sistema se volvería lento o pesado porque todos tendrían que esperar a que se liberen los bloqueos uno por uno.
