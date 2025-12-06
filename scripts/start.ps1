param(
  [string]$ConfigPath = "$(Join-Path (Split-Path -Parent $PSCommandPath) '..\config\environment.json')",
  [string]$LogDir = "$(Join-Path (Split-Path -Parent $PSCommandPath) '..\logs')",
  [switch]$SkipDB,
  [switch]$SkipRedis,
  [switch]$SkipBack,
  [switch]$SkipFront,
  [switch]$HealthCheck
)
if (!(Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir | Out-Null }
$ts = Get-Date -Format 'yyyyMMdd-HHmmss'
$logFile = Join-Path $LogDir "start-$ts.log"
function Write-Status { param([string]$m) Write-Output $m; Add-Content -Path $logFile -Value $m }
function Ensure-Path { param([string]$p) if ($p -and (Test-Path $p)) { return $true } else { Write-Status "Missing path: $p"; return $false } }
function Test-Port { param([int]$Port) try { $c = Test-NetConnection -ComputerName '127.0.0.1' -Port $Port -WarningAction SilentlyContinue; return $c.TcpTestSucceeded } catch { return $false } }
function Wait-Port { param([int]$Port,[int]$Timeout=30) $i=0; while ($i -lt $Timeout) { if (Test-Port -Port $Port) { return $true } Start-Sleep -Seconds 1; $i++ } return $false }
function Wait-Url { param([string]$Url,[int]$Timeout=30) $i=0; while ($i -lt $Timeout) { try { $r=Invoke-WebRequest -Uri $Url -UseBasicParsing -TimeoutSec 5; if ($r.StatusCode -ge 200 -and $r.StatusCode -lt 500) { return $true } } catch {} Start-Sleep -Seconds 1; $i++ } return $false }
try { $cfgRaw = Get-Content $ConfigPath -Raw -Encoding UTF8 } catch { Write-Status "Failed to read config: $ConfigPath"; exit 1 }
try { $cfg = $cfgRaw | ConvertFrom-Json } catch { Write-Status "Invalid JSON: $ConfigPath"; exit 1 }
if ($cfg.JAVA_HOME -and (Test-Path $cfg.JAVA_HOME)) { $env:JAVA_HOME = $cfg.JAVA_HOME; $env:Path = "$($cfg.JAVA_HOME)\bin;$env:Path" } else { Write-Status "JAVA_HOME not set or path missing: $($cfg.JAVA_HOME)" }
if ($cfg.MAVEN_HOME -and (Test-Path $cfg.MAVEN_HOME)) { $env:Path = "$($cfg.MAVEN_HOME)\bin;$env:Path" } else { Write-Status "MAVEN_HOME missing, using system mvn if available" }
if ($cfg.NODE_HOME -and (Test-Path $cfg.NODE_HOME)) { $env:Path = "$($cfg.NODE_HOME)\bin;$env:Path" } else { Write-Status "NODE_HOME missing, using system node/npm if available" }
function Start-MySQL {
  if ($SkipDB) { Write-Status 'Skip MySQL'; return }
  $mysqld = Join-Path $cfg.MYSQL.basedir 'bin\mysqld.exe'
  if (!(Ensure-Path $mysqld) -or !(Ensure-Path $cfg.MYSQL.datadir)) { return }
  if (Test-Port -Port $cfg.MYSQL.port) { Write-Status "MySQL already up on $($cfg.MYSQL.port)"; return }
  Write-Status 'Starting MySQL'
  Start-Process -FilePath $mysqld -ArgumentList "--basedir=$($cfg.MYSQL.basedir) --datadir=$($cfg.MYSQL.datadir) --port=$($cfg.MYSQL.port) --console" -WindowStyle Minimized | Out-Null
  if (Wait-Port -Port $cfg.MYSQL.port -Timeout 60) { Write-Status 'MySQL started' } else { Write-Status 'MySQL start timeout' }
}
function Start-Redis {
  if ($SkipRedis) { Write-Status 'Skip Redis'; return }
  $redis = $cfg.REDIS.exe
  if (!(Ensure-Path $redis)) { return }
  if (Test-Port -Port $cfg.REDIS.port) { Write-Status "Redis already up on $($cfg.REDIS.port)"; return }
  Write-Status 'Starting Redis'
  Start-Process -FilePath $redis -ArgumentList "--port $($cfg.REDIS.port)" -WindowStyle Minimized | Out-Null
  if (Wait-Port -Port $cfg.REDIS.port -Timeout 30) { Write-Status 'Redis started' } else { Write-Status 'Redis start timeout' }
}
function Start-Backend {
  if ($SkipBack) { Write-Status 'Skip Backend'; return }
  $cwd = Resolve-Path $cfg.BACKEND.cwd
  Write-Status "Starting Backend in $cwd"
  Start-Process -FilePath 'cmd' -ArgumentList "/k mvn spring-boot:run" -WorkingDirectory $cwd -WindowStyle Normal | Out-Null
  if ($HealthCheck) { if (Wait-Port -Port $cfg.BACKEND.port -Timeout 60) { Write-Status 'Backend port ready' } else { Write-Status 'Backend port wait timeout' } }
}
function Start-Frontend {
  if ($SkipFront) { Write-Status 'Skip Frontend'; return }
  $cwd = Resolve-Path $cfg.FRONTEND.cwd
  Write-Status "Starting Frontend in $cwd"
  Start-Process -FilePath 'cmd' -ArgumentList "/k npm run dev" -WorkingDirectory $cwd -WindowStyle Normal | Out-Null
  if ($HealthCheck) { if (Wait-Port -Port $cfg.FRONTEND.port -Timeout 60) { Write-Status 'Frontend port ready' } else { Write-Status 'Frontend port wait timeout' } }
}
Start-MySQL
Start-Redis
Start-Backend
Start-Frontend
Write-Status 'Startup sequence finished'
