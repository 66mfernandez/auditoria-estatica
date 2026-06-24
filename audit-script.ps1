Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "   EJECUTANDO SCRIPT DE AUDITORÍA ESTÁTICA   " -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

# 1. Validar la existencia del proyecto
$projectPath = "./DemoAuditApp/DemoAuditApp.csproj"
if (-not (Test-Path $projectPath)) {
    Write-Error "Error: No se encontró el proyecto en la ruta especificada."
    exit 1
}

# 2. Restaurar dependencias
Write-Host "[1/3] Restaurando dependencias NuGet..." -ForegroundColor Yellow
dotnet restore $projectPath
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Falla crítica en la restauración de paquetes." -ForegroundColor Red
    exit 1
}

# 3. Compilación y Análisis Estático Avanzado
Write-Host "[2/3] Ejecutando compilación con .NET Analyzers (Análisis Estático)..." -ForegroundColor Yellow
# Redirigimos errores a un archivo temporal para construir luego el reporte
$logFile = "build-audit-output.log"
dotnet build $projectPath --no-restore /p:TreatWarningsAsErrors=true > $logFile 2>&1
$buildResult = $LASTEXITCODE

# 4. Evaluación del Resultado de la Auditoría
Write-Host "[3/3] Evaluando métricas y estándares de calidad..." -ForegroundColor Yellow

if ($buildResult -ne 0) {
    Write-Host "❌ AUDITORÍA RECHAZADA: El código viola las reglas estáticas de calidad o seguridad." -ForegroundColor Red
    Write-Host "Revise el archivo '$logFile' o la salida de la consola para ver los detalles del error." -ForegroundColor Red
    exit 1
} else {
    Write-Host "✅ AUDITORÍA APROBADA: El código cumple con los estándares mínimos requeridos." -ForegroundColor Green
    if (Test-Path $logFile) { Remove-Item $logFile }
    exit 0
}