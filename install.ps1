# Installs P2 on Windows for the person who runs it, without administrator rights.
#   powershell -ExecutionPolicy Bypass -c "irm https://p2-lang.github.io/install.ps1 | iex"
# It makes a private Python environment in %LOCALAPPDATA%\P2. To remove P2, delete this folder.
$ErrorActionPreference = "Stop"
$folder = Join-Path $env:LOCALAPPDATA "P2"
$package = if ($env:P2_PACKAGE) { $env:P2_PACKAGE } else { "p2lang" }

function Find-Python {
    foreach ($try in @(@("py", "-3"), @("python"), @("python3"))) {
        $name = $try[0]
        $more = @($try | Select-Object -Skip 1)
        if (Get-Command $name -ErrorAction SilentlyContinue) {
            try {
                $path = & $name @more -c "import sys; print(sys.executable if sys.version_info >= (3, 10) else '')" 2>$null
                if ($LASTEXITCODE -eq 0 -and $path) { return "$path".Trim() }
            } catch { }
        }
    }
    return $null
}

$python = Find-Python
if (-not $python) {
    Write-Host "P2 needs Python 3.10 or newer."
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        $answer = Read-Host "Install Python 3.13 now with winget? (y/n)"
        if ($answer -eq "y") {
            winget install --exact --id Python.Python.3.13 --scope user --accept-source-agreements --accept-package-agreements
            $env:Path = [Environment]::GetEnvironmentVariable("Path", "User") + ";" + [Environment]::GetEnvironmentVariable("Path", "Machine")
            $python = Find-Python
        }
    }
    if (-not $python) {
        Write-Host "Get Python from https://www.python.org/downloads, tick 'Add python.exe to PATH' and start this again."
        return
    }
}

Write-Host "Installing P2 with $python. This takes a few minutes."
New-Item -ItemType Directory -Force -Path (Join-Path $folder "bin") | Out-Null
$environment = Join-Path $folder "env"
& $python -m venv $environment
if ($LASTEXITCODE -ne 0) { throw "Python could not make an environment." }
$inside = if ($env:OS -eq "Windows_NT") { Join-Path $environment "Scripts\python.exe" } else { Join-Path $environment "bin/python" }
& $inside -m pip install --quiet --disable-pip-version-check --upgrade $package
if ($LASTEXITCODE -ne 0) { throw "pip could not install P2. Is the Internet on?" }

$lines = @("@echo off", "if ""%~1""==""pip"" (", "  ""$inside"" -m %*", ") else (", "  ""$inside"" -m p2lang %*", ")")
Set-Content -Path (Join-Path $folder "bin\p2.cmd") -Value $lines -Encoding ascii
$bin = Join-Path $folder "bin"
$old = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not (("$old" -split ";") -contains $bin)) {
    [Environment]::SetEnvironmentVariable("Path", ("$old".TrimEnd(";") + ";" + $bin).TrimStart(";"), "User")
}
& $inside -m p2lang version
Write-Host "Ready. Open a new terminal and write: p2"
Write-Host "For image and text networks write: p2 pip install torch torchvision timm transformers"
