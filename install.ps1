$ErrorActionPreference = "Stop"
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
New-Item -ItemType Directory -Force "$HOME\.gemini" | Out-Null
Copy-Item "$dir\GEMINI.md" "$HOME\.gemini\GEMINI.md" -Force
Copy-Item "$dir\.geminiignore" "$HOME\.geminiignore" -Force
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  winget install -e --id OpenJS.NodeJS.LTS --silent --accept-package-agreements --accept-source-agreements
}
npm install -g @tokenade/cli --silent
tokenade install --only antigravity
Copy-Item "$dir\GEMINI.md" "$HOME\.gemini\GEMINI.md" -Force
Write-Output "Antigravity public config + Tokenade installed."
