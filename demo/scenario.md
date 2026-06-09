# Escenario - TiendaBrava

TiendaBrava es una tienda en línea pequeña que vende productos con inventario limitado.

Cuando un cliente confirma un pedido, el sistema debe:

1. registrar el pago
2. actualizar el estado del pedido
3. descontar inventario
4. preparar el envío

La tienda quiere evitar situaciones como:

- pagos confirmados con pedidos todavía pendientes
- inventario descontado, pero pedido sin confirmar
- dos clientes comprando la última unidad al mismo tiempo
- envíos preparados para pedidos que no quedaron válidos

## Pregunta central

¿Qué pasa si una de esas operaciones falla a la mitad?

Esa es la puerta de entrada a las transacciones.
