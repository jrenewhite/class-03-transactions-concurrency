# Scripts de validación

Esta carpeta contiene los comandos para operar el entorno y validar formalmente las actividades de Clase 03.

## Comandos disponibles

- `session.sh <up|down|reset|seed|psql|test|run|run-all>`
- `session.ps1 <up|down|reset|seed|psql|test|run|run-all>`
- `run-activity.sh <activity-name>`
- `run-activity.ps1 <activity-name>`
- `run-all.sh`
- `run-all.ps1`
- `connection-info`
- `check <activity-name>`
- `check all`

## Flujo recomendado

Dentro del devcontainer:

- `connection-info`
- `check class-activity-01`
- `check class-activity-02`
- `check home-activity`
- `check all`

Fuera del devcontainer:

- usa `session.sh` o `session.ps1` para levantar o resetear el stack
- usa `run-activity.sh` o `run-activity.ps1` si quieres validar desde host

## Qué valida `run-activity`

### `class-activity-01`

- existe `submission.md`
- existe `REPORT.md`
- existe `## Operación crítica`
- existe `## Pasos de la transacción`
- existe `## Qué debe pasar si falla`
- al menos 3 pasos

### `class-activity-02`

- existe `submission.md`
- existe `REPORT.md`
- existe `## Recurso compartido`
- existe `## Operaciones simultáneas`
- existe `## Posible inconsistencia`
- existe `## Mitigación conceptual`

### `home-activity`

- existe `submission.md`
- existe `REPORT.md`
- existe `## Operación elegida`
- existe `## Regla de negocio que protege`
- existe `## Pasos propuestos`
- existe `## Estrategia de transacción`
- existe `## Riesgo de concurrencia`
- existe `## Reflexión final`
- al menos 4 pasos

## Qué no valida

El script no califica semántica profunda.

No decide automáticamente:

- si la operación elegida era la mejor
- si la estrategia de transacción es suficiente
- si la mitigación conceptual cubre todos los riesgos

## Evidencia generada

Cada corrida actualiza:

```txt
activities/<activity>/actual/validation.txt
```
