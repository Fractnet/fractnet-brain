# Links the brain's skills so Claude Code (.claude/skills), Codex and Antigravity (.agents/skills) all find them.
# Brain repo:  ./.agents/link-skills.ps1         -> .claude/skills
# Game repo:   ./.brain/.agents/link-skills.ps1  -> .agents/skills and .claude/skills (update-brain.ps1 runs this)
# Run from the repo root. The links are local junctions and are gitignored; re-run after cloning or moving a repo.
$ErrorActionPreference = 'Stop'

$skills = Join-Path $PSScriptRoot 'skills'
$repo = (Get-Location).Path
$brainRoot = (Resolve-Path (Split-Path $PSScriptRoot -Parent)).Path

if ($brainRoot -eq $repo) { $links = @('.claude\skills') }
else { $links = @('.agents\skills', '.claude\skills') }

foreach ($link in $links) {
    $path = Join-Path $repo $link
    $item = Get-Item $path -Force -ErrorAction SilentlyContinue
    if ($item) {
        if (-not $item.LinkType) { throw "$link is a real folder. Move its skills into the brain's .agents/skills, then delete it." }
        $item.Delete() # removes the link only, never the target
    }
    New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null
    New-Item -ItemType Junction -Path $path -Target $skills | Out-Null
    Write-Output "Linked $link"
}
