#!/usr/bin/env bash
set -euo pipefail

if [[ -n ${SCRIPT_PATH-} ]]; then
  script_source="$SCRIPT_PATH"
elif [[ -n ${BASH_SOURCE[0]-} ]]; then
  script_source="${BASH_SOURCE[0]}"
else
  script_source="$0"
fi
script_dir="$(cd "$(dirname "$script_source")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"

usage() {
  echo "Uso: $(basename "$0") <activity-name>" >&2
  exit 1
}

require_file() {
  local path="$1"
  if [[ ! -f "$path" ]]; then
    echo "ERROR: falta '$path'." >&2
    exit 1
  fi
}

require_nonempty() {
  local path="$1"
  if [[ ! -s "$path" ]]; then
    echo "ERROR: '$path' esta vacio." >&2
    exit 1
  fi
}

require_section() {
  local heading="$1"
  local path="$2"
  if ! grep -Eq "^##[[:space:]]+${heading}[[:space:]]*$" "$path"; then
    echo "ERROR: falta la seccion '## $heading' en '$path'." >&2
    exit 1
  fi
}

extract_section() {
  local heading="$1"
  local path="$2"
  awk -v heading="## ${heading}" '
    $0 == heading { in_section=1; next }
    in_section && /^## / { exit }
    in_section { print }
  ' "$path"
}

count_markdown_rows() {
  awk '
    /^\|/ {
      if ($0 ~ /^\|[[:space:]-]+\|/) next
      rows++
    }
    END {
      if (rows >= 2) {
        print rows - 1
      } else {
        print 0
      }
    }
  '
}

count_nonempty_lines() {
  awk 'NF { count++ } END { print count + 0 }'
}

count_step_lines() {
  awk '
    /^[[:space:]]*[-*][[:space:]]+/ { count++ }
    /^[[:space:]]*[0-9]+\.[[:space:]]+/ { count++ }
    /^\|/ {
      if ($0 ~ /^\|[[:space:]-]+\|/) next
      rows++
    }
    END {
      table_steps = (rows >= 2) ? rows - 1 : 0
      if (table_steps > count) print table_steps
      else print count + 0
    }
  '
}

activity_name="${1:-}"
[[ -n "$activity_name" ]] || usage

activity_dir="$repo_root/activities/$activity_name"
submission_md="$activity_dir/submission.md"
report_md="$activity_dir/REPORT.md"
actual_dir="$activity_dir/actual"
validation_report="$actual_dir/validation.txt"

if [[ ! -d "$activity_dir" ]]; then
  echo "ERROR: no existe la actividad '$activity_name'." >&2
  exit 1
fi

require_file "$submission_md"
require_file "$report_md"
require_nonempty "$submission_md"
require_nonempty "$report_md"

mkdir -p "$actual_dir"

case "$activity_name" in
  class-activity-01)
    require_section "Operación crítica" "$submission_md"
    require_section "Pasos de la transacción" "$submission_md"
    require_section "Qué debe pasar si falla" "$submission_md"
    operation_lines="$(extract_section "Operación crítica" "$submission_md" | count_nonempty_lines)"
    steps_count="$(extract_section "Pasos de la transacción" "$submission_md" | count_step_lines)"
    fallback_lines="$(extract_section "Qué debe pasar si falla" "$submission_md" | count_nonempty_lines)"
    if (( operation_lines < 1 )); then
      echo "ERROR: la seccion 'Operacion critica' no debe estar vacia." >&2
      exit 1
    fi
    if (( steps_count < 3 )); then
      echo "ERROR: se esperaban al menos 3 pasos de transaccion; se encontraron $steps_count." >&2
      exit 1
    fi
    if (( fallback_lines < 1 )); then
      echo "ERROR: la seccion 'Que debe pasar si falla' no debe estar vacia." >&2
      exit 1
    fi
    {
      echo "Actividad: $activity_name"
      echo "Operacion critica: presente"
      echo "Pasos de la transaccion detectados: $steps_count"
      echo "Que debe pasar si falla: presente"
      echo "Estado: validacion publica aprobada"
    } > "$validation_report"
    ;;
  class-activity-02)
    require_section "Recurso compartido" "$submission_md"
    require_section "Operaciones simultáneas" "$submission_md"
    require_section "Posible inconsistencia" "$submission_md"
    require_section "Mitigación conceptual" "$submission_md"
    shared_lines="$(extract_section "Recurso compartido" "$submission_md" | count_nonempty_lines)"
    concurrent_steps="$(extract_section "Operaciones simultáneas" "$submission_md" | count_step_lines)"
    inconsistency_lines="$(extract_section "Posible inconsistencia" "$submission_md" | count_nonempty_lines)"
    mitigation_lines="$(extract_section "Mitigación conceptual" "$submission_md" | count_nonempty_lines)"
    if (( shared_lines < 1 )); then
      echo "ERROR: la seccion 'Recurso compartido' no debe estar vacia." >&2
      exit 1
    fi
    if (( concurrent_steps < 2 )); then
      echo "ERROR: se esperaban al menos 2 operaciones simultaneas; se encontraron $concurrent_steps." >&2
      exit 1
    fi
    if (( inconsistency_lines < 1 )); then
      echo "ERROR: la seccion 'Posible inconsistencia' no debe estar vacia." >&2
      exit 1
    fi
    if (( mitigation_lines < 1 )); then
      echo "ERROR: la seccion 'Mitigacion conceptual' no debe estar vacia." >&2
      exit 1
    fi
    {
      echo "Actividad: $activity_name"
      echo "Recurso compartido: presente"
      echo "Operaciones simultaneas detectadas: $concurrent_steps"
      echo "Posible inconsistencia: presente"
      echo "Mitigacion conceptual: presente"
      echo "Estado: validacion publica aprobada"
    } > "$validation_report"
    ;;
  home-activity)
    require_section "Operación elegida" "$submission_md"
    require_section "Regla de negocio que protege" "$submission_md"
    require_section "Pasos propuestos" "$submission_md"
    require_section "Estrategia de transacción" "$submission_md"
    require_section "Riesgo de concurrencia" "$submission_md"
    require_section "Reflexión final" "$submission_md"
    chosen_lines="$(extract_section "Operación elegida" "$submission_md" | count_nonempty_lines)"
    rule_lines="$(extract_section "Regla de negocio que protege" "$submission_md" | count_nonempty_lines)"
    steps_count="$(extract_section "Pasos propuestos" "$submission_md" | count_step_lines)"
    strategy_lines="$(extract_section "Estrategia de transacción" "$submission_md" | count_nonempty_lines)"
    risk_lines="$(extract_section "Riesgo de concurrencia" "$submission_md" | count_nonempty_lines)"
    reflection_lines="$(extract_section "Reflexión final" "$submission_md" | count_nonempty_lines)"
    if (( chosen_lines < 1 )); then
      echo "ERROR: la seccion 'Operacion elegida' no debe estar vacia." >&2
      exit 1
    fi
    if (( rule_lines < 1 )); then
      echo "ERROR: la seccion 'Regla de negocio que protege' no debe estar vacia." >&2
      exit 1
    fi
    if (( steps_count < 4 )); then
      echo "ERROR: se esperaban al menos 4 pasos propuestos; se encontraron $steps_count." >&2
      exit 1
    fi
    if (( strategy_lines < 1 )); then
      echo "ERROR: la seccion 'Estrategia de transaccion' no debe estar vacia." >&2
      exit 1
    fi
    if (( risk_lines < 1 )); then
      echo "ERROR: la seccion 'Riesgo de concurrencia' no debe estar vacia." >&2
      exit 1
    fi
    if (( reflection_lines < 1 )); then
      echo "ERROR: la seccion 'Reflexion final' no debe estar vacia." >&2
      exit 1
    fi
    {
      echo "Actividad: $activity_name"
      echo "Operacion elegida: presente"
      echo "Regla de negocio que protege: presente"
      echo "Pasos propuestos detectados: $steps_count"
      echo "Estrategia de transaccion: presente"
      echo "Riesgo de concurrencia: presente"
      echo "Reflexion final: presente"
      echo "Estado: validacion publica aprobada"
    } > "$validation_report"
    ;;
  *)
    echo "ERROR: actividad no soportada '$activity_name'." >&2
    exit 1
    ;;
esac

echo "OK: $activity_name -> $validation_report"
