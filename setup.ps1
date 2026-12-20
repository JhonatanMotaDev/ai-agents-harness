$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Link-Or-Copy {
    param(
        [string]$Source,
        [string]$Target
    )
    $TargetDir = Split-Path -Parent $Target
    if (-not (Test-Path $TargetDir)) {
        New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
    }
    if (Test-Path $Target) {
        Remove-Item $Target -Recurse -Force
    }
    try {
        New-Item -ItemType SymbolicLink -Path $Target -Target $Source -Force | Out-Null
        Write-Host "[OK] Symlink: $Target -> $Source"
    } catch {
        Copy-Item -Path $Source -Destination $Target -Recurse -Force
        Write-Host "[OK] Copiado (sem permissao de symlink): $Target"
    }
}

# OpenCode
Link-Or-Copy "$RepoDir\AGENTS.md" "$HOME\.config\opencode\AGENTS.md"

# Claude Code
Link-Or-Copy "$RepoDir\AGENTS.md" "$HOME\.claude\CLAUDE.md"
Link-Or-Copy "$RepoDir\skills" "$HOME\.claude\skills"

# AGY (Antigravity)
Link-Or-Copy "$RepoDir\AGENTS.md" "$HOME\.gemini\AGENTS.md"
Link-Or-Copy "$RepoDir\skills" "$HOME\.gemini\config\skills"

Write-Host "`nSetup concluido!"
