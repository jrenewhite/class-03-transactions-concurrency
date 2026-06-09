# Clase 03 - Transacciones y concurrencia

Repositorio student-facing de la tercera sesión de **Sistemas Avanzados de Bases de Datos**.

## Objetivo de la clase

En esta sesión vamos a trabajar una idea muy importante:

**hay operaciones del negocio que no pueden quedarse a medias.**

La clase conecta:

- reglas de negocio
- estados válidos
- transacciones
- concurrencia

Usaremos un escenario común llamado **TiendaBrava**.

## Qué incluye este repo

- `slides/session.pdf`: material publicado para alumnos
- `demo/`: escenario y recorrido guiado
- `activities/`: dos actividades de clase y una actividad de casa
- `scripts/`: validación pública y utilidades del entorno
- `docs/evaluation-check.md`: cómo se conectan resultados, procedimiento y pregunta oral
- `diagrams/`: diagramas de apoyo

## Quick Start para Windows

La forma recomendada es usar **VS Code + Dev Containers + Docker Desktop**.

### Prerrequisitos

- Docker Desktop abierto
- VS Code
- extensión `Dev Containers`
- Git

### Flujo recomendado

1. Clona el repositorio.
2. Ábrelo en VS Code.
3. Ejecuta `Dev Containers: Reopen in Container`.
4. Espera a que arranquen `postgres`, `workspace` y `adminer`.
5. Abre una terminal dentro del devcontainer.
6. Si limpiaste la pantalla, corre `connection-info`.
7. Lee `demo/walkthrough.md`.
8. Completa en este orden:
   - `class-activity-01`
   - `class-activity-02`
   - `home-activity`
9. Valida con `check class-activity-01`, `check class-activity-02`, `check home-activity` o `check all`.

## Extensiones útiles dentro del devcontainer

El devcontainer instala:

- PostgreSQL Client
- Rainbow CSV
- PowerShell
- Markdown All in One
- Docker

## Comandos recomendados dentro del devcontainer

```bash
connection-info
check class-activity-01
check class-activity-02
check home-activity
check all
```

Dentro del devcontainer normalmente no necesitas `up`.

## Comandos útiles fuera del devcontainer

Bash:

```bash
./scripts/session.sh up
./scripts/session.sh reset
./scripts/session.sh seed
./scripts/session.sh psql
./scripts/session.sh test
./scripts/run-activity.sh class-activity-01
./scripts/run-activity.sh class-activity-02
./scripts/run-activity.sh home-activity
./scripts/run-all.sh
```

PowerShell:

```powershell
.\scripts\session.ps1 up
.\scripts\session.ps1 reset
.\scripts\session.ps1 seed
.\scripts\session.ps1 psql
.\scripts\session.ps1 test
.\scripts\run-activity.ps1 class-activity-01
.\scripts\run-activity.ps1 class-activity-02
.\scripts\run-activity.ps1 home-activity
.\scripts\run-all.ps1
```

## Datos de conexión

PostgreSQL corre con:

- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

Dentro del devcontainer:

- host: `postgres`
- port: `5432`

Desde Windows o desde cualquier cliente fuera del contenedor:

- host: `localhost`
- port: `5432`

## Cliente web opcional

Si la extensión de PostgreSQL no conecta, usa Adminer:

- URL: `http://localhost:8080`
- sistema: `PostgreSQL`
- servidor: `postgres`
- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

## Qué archivos debes editar

- `activities/class-activity-01/submission.md`
- `activities/class-activity-01/REPORT.md`
- `activities/class-activity-02/submission.md`
- `activities/class-activity-02/REPORT.md`
- `activities/home-activity/submission.md`
- `activities/home-activity/REPORT.md`

## Qué entregar

Para cada actividad:

- `submission.md`
- `REPORT.md`

La validación pública también genera evidencia en:

- `activities/<activity>/actual/validation.txt`

## Cómo funciona la evaluación de actividades

Cada actividad evaluada usa:

- Resultados: 4 puntos
- Procedimiento: 2 puntos
- Pregunta oral: 2 puntos
- Total: 8 puntos

En Clase 03, **resultados** significa que tu entrega:

- existe
- cumple la estructura mínima
- incluye las secciones pedidas
- pasa la validación pública

## Qué valida el script

El script revisa cosas formales, por ejemplo:

- que exista `submission.md`
- que exista `REPORT.md`
- que no estén vacíos
- que aparezcan las secciones obligatorias
- que haya suficientes pasos o filas

## Qué no valida el script

El script no decide si tu razonamiento es el mejor posible.

No valida automáticamente:

- si elegiste la operación más crítica
- si la mitigación conceptual es la mejor
- si tu explicación oral sería suficiente

Eso lo revisa el instructor.

## Flujo recomendado de trabajo

1. Lee `slides/session.pdf`.
2. Lee `demo/scenario.md`.
3. Sigue `demo/walkthrough.md`.
4. Completa `class-activity-01`.
5. Completa `class-activity-02`.
6. Completa `home-activity`.
7. Valida todo con `check all`.

## Recordatorio breve del proyecto final

En Clase 03 solo recuerda esto:

- debes enviar tus 5 opciones de proyecto final
- en Clase 04 entraremos con más detalle a los problemas de cada empresa

## Troubleshooting

### No veo datos de conexión en la terminal

Corre:

```bash
connection-info
```

### La extensión de PostgreSQL no conecta

Usa Adminer en `http://localhost:8080`.

### El script marca error en una sección

Revisa que los títulos coincidan exactamente con los de la actividad.

### El stack no arranca

- confirma que Docker Desktop esté abierto
- revisa si el puerto `5432` ya está ocupado por otro stack
- prueba `./scripts/session.sh reset`

## IA responsable

La IA puede ayudarte a pensar, ordenar ideas o revisar redacción.

Pero sigue siendo tu responsabilidad:

- decidir
- justificar
- validar
- explicar tu operación crítica
- responder preguntas orales
