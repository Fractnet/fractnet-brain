# One-time setup per PC: links this brain's skills at user level, so every Claude Code, Codex and Antigravity
# session finds them, whatever folder it starts in. Run it from the brain clone: ./.agents/link-skills.ps1
# Links are local junctions; `git pull` in the brain updates the skills everywhere. Delete a link to undo it.
$ErrorActionPreference = 'Stop'

$skills = Join-Path $PSScriptRoot 'skills'
if ((Split-Path (Split-Path $PSScriptRoot -Parent) -Leaf) -eq '.brain') {
    throw "Run this from the brain clone, not a game's .brain submodule."
}

$links = @(
    (Join-Path $HOME '.claude\skills'),         # Claude Code
    (Join-Path $HOME '.agents\skills'),         # Codex
    (Join-Path $HOME '.gemini\config\skills')   # Antigravity
)

foreach ($path in $links) {
    $item = Get-Item $path -Force -ErrorAction SilentlyContinue
    if ($item) {
        if (-not $item.LinkType) { throw "$path is a real folder. Move its skills into the brain's .agents/skills, then delete it." }
        $item.Delete() # removes the link only, never the target
    }
    New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null
    New-Item -ItemType Junction -Path $path -Target $skills | Out-Null
    Write-Output "Linked $path"
}
