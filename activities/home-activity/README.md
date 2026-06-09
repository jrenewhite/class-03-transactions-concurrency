# Home Activity - Diseñar una operación segura

## Objetivo

Diseñar una operación importante del negocio que debe protegerse con una transacción.

## Pregunta guía

**¿Cómo protegerías una operación importante para que no deje datos inconsistentes?**

## Qué debes hacer

Trabaja sobre TiendaBrava o un caso equivalente del mismo dominio.

Completa:

- `submission.md`
- `REPORT.md`

## Entrega esperada

En `submission.md` debes incluir:

- `## Operación elegida`
- `## Regla de negocio que protege`
- `## Pasos propuestos`
- `## Estrategia de transacción`
- `## Riesgo de concurrencia`
- `## Reflexión final`
- al menos 4 pasos

## Flujo recomendado

1. Elige una operación crítica.
2. Explica qué regla protege.
3. Describe los pasos y riesgos si falla.
4. Explica cuándo harías COMMIT o ROLLBACK.
5. Piensa si dos usuarios podrían competir por el mismo dato.
6. Corre:

```bash
check home-activity
```
