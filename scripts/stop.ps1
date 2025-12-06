param(
  [string]$ConfigPath = "$(Join-Path (Split-Path -Parent $PSCommandPath) '..\config\environment.json')",
  [string]$LogDir = "$(Join-Path (Split-Path -Parent $PSCommandPath) '..\logs')"
)
if (!(Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir | Out-Null }
$ts = Get-Date -Format 'yyyyMMdd-HHmmss'
$logFile = Join-Path $LogDir "stop-$ts.log"
$cfg = Get-Content $ConfigPath -Raw -Encoding UTF8 | ConvertFrom-Json
function Write-Status { param([string]$m) Write-Output $m; Add-Content -Path $logFile -Value $m }
function Stop-ByPort { param([int]$Port) try { $cons = Get-NetTCPConnection -LocalPort $Port -ErrorAction SilentlyContinue; $pids = $cons | Select-Object -ExpandProperty OwningProcess | Sort-Object -Unique; foreach ($pid in $pids) { if ($pid) { Write-Status "Stopping PID $pid on port $Port"; Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue } } } catch {} }
function Stop-MySQL { try { Get-Process -Name 'mysqld' -ErrorAction SilentlyContinue | ForEach-Object { Write-Status "Stopping mysqld PID $($_.Id)"; Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue } } catch {} ; Stop-ByPort -Port $cfg.MYSQL.port }
function Stop-Redis { try { Get-Process -Name 'redis-server' -ErrorAction SilentlyContinue | ForEach-Object { Write-Status "Stopping redis PID $($_.Id)"; Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue } } catch {} ; Stop-ByPort -Port $cfg.REDIS.port }
function Stop-Backend { Stop-ByPort -Port $cfg.BACKEND.port }
function Stop-Frontend { Stop-ByPort -Port $cfg.FRONTEND.port }
Stop-Frontend
Stop-Backend
Stop-Redis
Stop-MySQL
Write-Status 'Stop sequence finished'
