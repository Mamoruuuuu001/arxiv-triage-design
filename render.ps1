# Render every PlantUML diagram in design\ to PNG (Windows PowerShell).
# Usage:  powershell -ExecutionPolicy Bypass -File .\render.ps1
# Needs Java and plantuml.jar in the tools\ folder (see README, "Windows").
# Output: design\diagrams\
$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

$jar = Join-Path $PSScriptRoot "tools\plantuml.jar"
if (-not (Test-Path $jar)) {
    Write-Host "plantuml.jar not found. Download it from https://plantuml.com/download and save it as tools\plantuml.jar"
    exit 1
}
if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    Write-Host "Java not found. Install it with: winget install Microsoft.OpenJDK.21  (then open a new terminal)"
    exit 1
}

$out = Join-Path $PSScriptRoot "design\diagrams"
New-Item -ItemType Directory -Force -Path $out | Out-Null

$files = @(Get-ChildItem "design\*.puml" | ForEach-Object { $_.FullName })
$files += (Resolve-Path "design\02_use_cases.md").Path

# Check the syntax first, so an error stops the script with the bad line number.
& java -jar $jar -checkonly @files
if ($LASTEXITCODE -ne 0) { Write-Host "Syntax error, see above."; exit 1 }

& java -jar $jar -tpng -o $out @files
if ($LASTEXITCODE -ne 0) { exit 1 }

Get-ChildItem $out | ForEach-Object { $_.Name }
Write-Host ""
Write-Host "For the class diagram PDF: open design\diagrams\04_class_diagram.png, press Ctrl+P, choose 'Microsoft Print to PDF', save as 04_class_diagram.pdf"
