Param(
  [Parameter(Position = 0)]
  [string]$ActivityName
)

function Show-Usage {
  Write-Host "Uso: .\scripts\run-activity.ps1 <activity-name>" -ForegroundColor Red
  exit 1
}

if (-not $ActivityName) {
  Show-Usage
}

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir '..')
$ActivityDir = Join-Path $RepoRoot "activities/$ActivityName"
$SubmissionMd = Join-Path $ActivityDir 'submission.md'
$ReportMd = Join-Path $ActivityDir 'REPORT.md'
$ActualDir = Join-Path $ActivityDir 'actual'
$ValidationReport = Join-Path $ActualDir 'validation.txt'

function Require-File {
  param([string]$Path)
  if (-not (Test-Path $Path -PathType Leaf)) {
    Write-Host "ERROR: falta '$Path'." -ForegroundColor Red
    exit 1
  }
}

function Require-NonEmpty {
  param([string]$Path)
  if (-not ((Get-Item $Path).Length -gt 0)) {
    Write-Host "ERROR: '$Path' esta vacio." -ForegroundColor Red
    exit 1
  }
}

function Require-Section {
  param(
    [string]$Heading,
    [string]$Path
  )

  $pattern = '^##\s+' + [regex]::Escape($Heading) + '\s*$'
  if (-not (Select-String -Path $Path -Pattern $pattern -Quiet)) {
    Write-Host "ERROR: falta la seccion '## $Heading' en '$Path'." -ForegroundColor Red
    exit 1
  }
}

function Get-SectionText {
  param(
    [string]$Heading,
    [string]$Path
  )

  $lines = Get-Content $Path
  $target = "## $Heading"
  $collect = $false
  $buffer = New-Object System.Collections.Generic.List[string]

  foreach ($line in $lines) {
    if ($line -eq $target) {
      $collect = $true
      continue
    }
    if ($collect -and $line -match '^##\s+') {
      break
    }
    if ($collect) {
      $buffer.Add($line)
    }
  }

  return $buffer
}

function Count-MarkdownRows {
  param([string[]]$Lines)

  $rows = @(
    $Lines |
      Where-Object { $_ -match '^\|' } |
      Where-Object { $_ -notmatch '^\|[\s-]+\|' }
  )

  if ($rows.Count -ge 2) {
    return ($rows.Count - 1)
  }

  return 0
}

function Count-NonEmptyLines {
  param([string[]]$Lines)

  $rows = @($Lines | Where-Object { $_.Trim().Length -gt 0 })
  return $rows.Count
}

function Count-StepLines {
  param([string[]]$Lines)

  $listRows = @(
    $Lines |
      Where-Object { $_ -match '^\s*[-*]\s+' -or $_ -match '^\s*\d+\.\s+' }
  )
  $tableRows = @(
    $Lines |
      Where-Object { $_ -match '^\|' } |
      Where-Object { $_ -notmatch '^\|[\s-]+\|' }
  )

  $tableCount = if ($tableRows.Count -ge 2) { $tableRows.Count - 1 } else { 0 }
  return [Math]::Max($listRows.Count, $tableCount)
}

if (-not (Test-Path $ActivityDir -PathType Container)) {
  Write-Host "ERROR: no existe la actividad '$ActivityName'." -ForegroundColor Red
  exit 1
}

Require-File $SubmissionMd
Require-File $ReportMd
Require-NonEmpty $SubmissionMd
Require-NonEmpty $ReportMd
New-Item -ItemType Directory -Force -Path $ActualDir | Out-Null

switch ($ActivityName) {
  'class-activity-01' {
    Require-Section 'Operación crítica' $SubmissionMd
    Require-Section 'Pasos de la transacción' $SubmissionMd
    Require-Section 'Qué debe pasar si falla' $SubmissionMd

    $operation = Count-NonEmptyLines (Get-SectionText 'Operación crítica' $SubmissionMd)
    $steps = Count-StepLines (Get-SectionText 'Pasos de la transacción' $SubmissionMd)
    $fallback = Count-NonEmptyLines (Get-SectionText 'Qué debe pasar si falla' $SubmissionMd)

    if ($operation -lt 1) {
      Write-Host "ERROR: la seccion 'Operacion critica' no debe estar vacia." -ForegroundColor Red
      exit 1
    }
    if ($steps -lt 3) {
      Write-Host "ERROR: se esperaban al menos 3 pasos de transaccion; se encontraron $steps." -ForegroundColor Red
      exit 1
    }
    if ($fallback -lt 1) {
      Write-Host "ERROR: la seccion 'Que debe pasar si falla' no debe estar vacia." -ForegroundColor Red
      exit 1
    }

    @(
      "Actividad: $ActivityName"
      "Operacion critica: presente"
      "Pasos de la transaccion detectados: $steps"
      "Que debe pasar si falla: presente"
      "Estado: validacion publica aprobada"
    ) | Set-Content -Encoding UTF8 $ValidationReport
  }
  'class-activity-02' {
    Require-Section 'Recurso compartido' $SubmissionMd
    Require-Section 'Operaciones simultáneas' $SubmissionMd
    Require-Section 'Posible inconsistencia' $SubmissionMd
    Require-Section 'Mitigación conceptual' $SubmissionMd

    $shared = Count-NonEmptyLines (Get-SectionText 'Recurso compartido' $SubmissionMd)
    $concurrent = Count-StepLines (Get-SectionText 'Operaciones simultáneas' $SubmissionMd)
    $inconsistency = Count-NonEmptyLines (Get-SectionText 'Posible inconsistencia' $SubmissionMd)
    $mitigation = Count-NonEmptyLines (Get-SectionText 'Mitigación conceptual' $SubmissionMd)

    if ($shared -lt 1) {
      Write-Host "ERROR: la seccion 'Recurso compartido' no debe estar vacia." -ForegroundColor Red
      exit 1
    }
    if ($concurrent -lt 2) {
      Write-Host "ERROR: se esperaban al menos 2 operaciones simultaneas; se encontraron $concurrent." -ForegroundColor Red
      exit 1
    }
    if ($inconsistency -lt 1) {
      Write-Host "ERROR: la seccion 'Posible inconsistencia' no debe estar vacia." -ForegroundColor Red
      exit 1
    }
    if ($mitigation -lt 1) {
      Write-Host "ERROR: la seccion 'Mitigacion conceptual' no debe estar vacia." -ForegroundColor Red
      exit 1
    }

    @(
      "Actividad: $ActivityName"
      "Recurso compartido: presente"
      "Operaciones simultaneas detectadas: $concurrent"
      "Posible inconsistencia: presente"
      "Mitigacion conceptual: presente"
      "Estado: validacion publica aprobada"
    ) | Set-Content -Encoding UTF8 $ValidationReport
  }
  'home-activity' {
    Require-Section 'Operación elegida' $SubmissionMd
    Require-Section 'Regla de negocio que protege' $SubmissionMd
    Require-Section 'Pasos propuestos' $SubmissionMd
    Require-Section 'Estrategia de transacción' $SubmissionMd
    Require-Section 'Riesgo de concurrencia' $SubmissionMd
    Require-Section 'Reflexión final' $SubmissionMd

    $chosen = Count-NonEmptyLines (Get-SectionText 'Operación elegida' $SubmissionMd)
    $rule = Count-NonEmptyLines (Get-SectionText 'Regla de negocio que protege' $SubmissionMd)
    $steps = Count-StepLines (Get-SectionText 'Pasos propuestos' $SubmissionMd)
    $strategy = Count-NonEmptyLines (Get-SectionText 'Estrategia de transacción' $SubmissionMd)
    $risk = Count-NonEmptyLines (Get-SectionText 'Riesgo de concurrencia' $SubmissionMd)
    $reflection = Count-NonEmptyLines (Get-SectionText 'Reflexión final' $SubmissionMd)

    if ($chosen -lt 1) {
      Write-Host "ERROR: la seccion 'Operacion elegida' no debe estar vacia." -ForegroundColor Red
      exit 1
    }
    if ($rule -lt 1) {
      Write-Host "ERROR: la seccion 'Regla de negocio que protege' no debe estar vacia." -ForegroundColor Red
      exit 1
    }
    if ($steps -lt 4) {
      Write-Host "ERROR: se esperaban al menos 4 pasos propuestos; se encontraron $steps." -ForegroundColor Red
      exit 1
    }
    if ($strategy -lt 1) {
      Write-Host "ERROR: la seccion 'Estrategia de transaccion' no debe estar vacia." -ForegroundColor Red
      exit 1
    }
    if ($risk -lt 1) {
      Write-Host "ERROR: la seccion 'Riesgo de concurrencia' no debe estar vacia." -ForegroundColor Red
      exit 1
    }
    if ($reflection -lt 1) {
      Write-Host "ERROR: la seccion 'Reflexion final' no debe estar vacia." -ForegroundColor Red
      exit 1
    }

    @(
      "Actividad: $ActivityName"
      "Operacion elegida: presente"
      "Regla de negocio que protege: presente"
      "Pasos propuestos detectados: $steps"
      "Estrategia de transaccion: presente"
      "Riesgo de concurrencia: presente"
      "Reflexion final: presente"
      "Estado: validacion publica aprobada"
    ) | Set-Content -Encoding UTF8 $ValidationReport
  }
  default {
    Write-Host "ERROR: actividad no soportada '$ActivityName'." -ForegroundColor Red
    exit 1
  }
}

Write-Host "OK: $ActivityName -> $ValidationReport"
