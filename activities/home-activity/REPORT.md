# Reporte - Home Activity

## 1. ¿Por qué elegiste esta operación?

Elegí todo el flujo de pago y envío (el checkout) porque es la parte más crítica de TiendaBrava. Conecta el dinero del cliente con las existencias reales en la bodega y el reparto del paquete; si este proceso falla, el negocio pierde dinero o clientes.

## 2. ¿Qué regla protege mejor?

Protege la regla de que **no se puede enviar ningún producto si el pago no se confirmó primero o si ya no hay stock real**. Así evitamos regalar mercancía que no se cobró o vender cosas que ya están agotadas.

## 3. ¿Qué podría quedar inconsistente si falla?

Si el sistema se traba a la mitad de los pasos y no usamos una transacción, podría pasar que al cliente sí se le reste el dinero de su banco (Paso 1) pero el sistema nunca guarde el pedido ni mande la orden de envío (Paso 4). El cliente se quedaría sin su dinero y sin su paquete, dejando los datos a medias.

## 4. ¿Dónde ves el mayor riesgo de concurrencia?

El mayor riesgo está en el **Paso 3 (inventory)** cuando solo queda un artículo. Si dos personas le dan clic a "Comprar" al mismo milisegundo, ambos procesos leerán que sí hay stock disponible antes de que el otro actualice la base de datos. Sin un bloqueo pesimista (`SELECT FOR UPDATE`) para poner en fila al segundo usuario, el sistema aprobaría dos envíos para una sola playera real.

## 5. ¿Qué aprendiste sobre consistencia?

Aprendí que la consistencia es hacer que lo que pasa en el sistema sea idéntico a lo que pasa en la vida real. Un sistema seguro no puede dejar las cosas a medias: o se completa todo el proceso de compra con éxito (se hace `COMMIT`) o, si algo falla, se borra todo el borrador para regresar al estado inicial (se hace `ROLLBACK`). Es una regla de todo o nada.
