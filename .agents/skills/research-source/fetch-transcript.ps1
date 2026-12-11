# Downloads a YouTube video's English transcript and metadata, and writes a clean de-duplicated text file.
# Usage: ./fetch-transcript.ps1 <url> [-Cookies <cookies.txt>] [-OutDir <folder>]
# Needs: python -m pip install --user yt-dlp
# Cookies: a Netscape cookies.txt exported from a browser signed in to YouTube (default: newest *cookies*.txt in Downloads).
# Only youtube.com and google.com lines are passed to yt-dlp, from a temporary copy that is deleted afterwards.
param(
    [Parameter(Mandatory)][string]$Url,
    [string]$Cookies,
    [string]$OutDir = (Join-Path $env:TEMP 'fractnet-transcripts')
)
$ErrorActionPreference = 'Stop'
$OutDir = Join-Path $OutDir (Get-Date -Format 'yyyyMMdd-HHmmss')
New-Item -ItemType Directory -Force $OutDir | Out-Null
$utf8 = New-Object System.Text.UTF8Encoding($false)

if (-not $Cookies) {
    $Cookies = Get-ChildItem (Join-Path $HOME 'Downloads') -Filter '*cookies*.txt' -File -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1 -ExpandProperty FullName
}
$cookieCopy = $null
if ($Cookies) {
    $cookieCopy = Join-Path $OutDir 'cookies.filtered.txt'
    $keep = @('# Netscape HTTP Cookie File') + (Get-Content $Cookies | Where-Object { $_ -match '^(#HttpOnly_)?\.?(youtube|google)\.com\s' })
    [IO.File]::WriteAllLines($cookieCopy, $keep, $utf8)
} else {
    Write-Warning 'No cookies file found; YouTube may show a bot wall. Export cookies.txt from a signed-in browser to Downloads.'
}

function Invoke-Ytdlp([string[]]$subArgs) {
    $a = @('-m', 'yt_dlp', '--skip-download', '--write-info-json', '--ignore-no-formats-error', '--sub-format', 'vtt',
        '-o', (Join-Path $OutDir '%(id)s.%(ext)s')) + $subArgs
    if ($cookieCopy) { $a += @('--cookies', $cookieCopy) }
    & python @a $Url | Out-Null
}

try {
    # Original-language auto captions first. Asking for translated "en" at the same time triggers HTTP 429.
    Invoke-Ytdlp @('--write-auto-subs', '--sub-langs', 'en-orig')
    $info = Get-ChildItem $OutDir -Filter '*.info.json' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if (-not $info) { throw 'yt-dlp returned no metadata. Check the URL, cookies and network.' }
    $meta = Get-Content $info.FullName -Raw -Encoding UTF8 | ConvertFrom-Json
    $id = $meta.id
    $vtt = Get-ChildItem $OutDir -Filter "$id.*.vtt" | Select-Object -First 1
    if (-not $vtt) {
        # Fall back to uploaded English subtitles (no translation).
        Invoke-Ytdlp @('--write-subs', '--sub-langs', 'en.*')
        $vtt = Get-ChildItem $OutDir -Filter "$id.*.vtt" | Select-Object -First 1
    }
    if (-not $vtt) { throw "No English captions for $id." }

    $lines = New-Object System.Collections.Generic.List[string]
    foreach ($l in (Get-Content $vtt.FullName -Encoding UTF8)) {
        if ($l -match '-->' -or $l -match '^(WEBVTT|Kind:|Language:|NOTE)' -or $l -match '^\s*\d*\s*$') { continue }
        $t = ([Net.WebUtility]::HtmlDecode(($l -replace '<[^>]+>', '')) -replace '\s+', ' ').Trim()
        if ($t -and ($lines.Count -eq 0 -or $lines[$lines.Count - 1] -ne $t)) { $lines.Add($t) }
    }
    $paras = for ($i = 0; $i -lt $lines.Count; $i += 15) { ($lines[$i..([Math]::Min($i + 14, $lines.Count - 1))]) -join ' ' }
    $txt = Join-Path $OutDir "$id.txt"
    [IO.File]::WriteAllLines($txt, [string[]]$paras, $utf8)

    $date = if ($meta.upload_date) { $meta.upload_date -replace '(\d{4})(\d{2})(\d{2})', '$1-$2-$3' } else { '?' }
    Write-Output "Title: $($meta.title)"
    Write-Output "Channel: $($meta.channel)"
    Write-Output "Date: $date | Length: $($meta.duration_string) | Captions: $($vtt.Name)"
    Write-Output "Transcript: $txt ($($lines.Count) lines)"
} finally {
    if ($cookieCopy -and (Test-Path $cookieCopy)) { Remove-Item $cookieCopy -Force }
}
