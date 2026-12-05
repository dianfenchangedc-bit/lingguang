# Lingguang desktop entry. MIT; see the repository LICENSE.
# Creates only a shortcut and a small icon. No downloads or browser changes.
[CmdletBinding()]
param(
    [ValidateSet('Auto', 'Chrome', 'Edge', 'DefaultBrowser')]
    [string]$Browser = 'Auto',
    [string]$DesktopDirectory = [Environment]::GetFolderPath('Desktop'),
    [string]$AssetDirectory = [IO.Path]::Combine([Environment]::GetFolderPath('LocalApplicationData'), 'Lingguang')
)

$ErrorActionPreference = 'Stop'
$siteUrl = 'https://prompt-atelier-1205.gardenguppy260.chatgpt.site/'
$entryName = [string]::Concat([char]0x7075, [char]0x5149)

function Find-LingguangBrowser([string]$Kind) {
    $roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:LOCALAPPDATA) |
        Where-Object { -not [string]::IsNullOrWhiteSpace($_) } | Select-Object -Unique
    $relative = if ($Kind -eq 'Chrome') { 'Google\Chrome\Application\chrome.exe' } else { 'Microsoft\Edge\Application\msedge.exe' }
    foreach ($basePath in $roots) {
        $candidate = Join-Path $basePath $relative
        if (Test-Path -LiteralPath $candidate -PathType Leaf) { return $candidate }
    }
    return $null
}

if ([string]::IsNullOrWhiteSpace($DesktopDirectory)) { throw 'Desktop folder is unavailable.' }
if (-not (Test-Path -LiteralPath $DesktopDirectory -PathType Container)) {
    New-Item -ItemType Directory -Path $DesktopDirectory -Force | Out-Null
}
$browserPath = $null
if ($Browser -eq 'Auto') {
    foreach ($kind in @('Chrome', 'Edge')) {
        $browserPath = Find-LingguangBrowser $kind
        if ($browserPath) { $Browser = $kind; break }
    }
} elseif ($Browser -ne 'DefaultBrowser') {
    $browserPath = Find-LingguangBrowser $Browser
    if (-not $browserPath) { throw ($Browser + ' is not installed. Choose Auto or DefaultBrowser.') }
}

New-Item -ItemType Directory -Path $AssetDirectory -Force | Out-Null
$iconPath = Join-Path $AssetDirectory 'lingguang-shortcut.ico'
[IO.File]::WriteAllBytes($iconPath, [Convert]::FromBase64String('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'))

if ($browserPath) {
    $shortcutPath = Join-Path $DesktopDirectory ($entryName + '.lnk')
    $shell = New-Object -ComObject WScript.Shell
    $arguments = '--app=' + $siteUrl
    if (Test-Path -LiteralPath $shortcutPath) {
        $existing = $shell.CreateShortcut($shortcutPath)
        if ($existing.Arguments -ne $arguments) {
            throw ('Another shortcut already uses this name: ' + $shortcutPath)
        }
    }
    $shortcut = $shell.CreateShortcut($shortcutPath)
    $shortcut.TargetPath = $browserPath
    $shortcut.Arguments = $arguments
    $shortcut.WorkingDirectory = Split-Path -Parent $browserPath
    $shortcut.Description = 'Lingguang - shared AI image prompts'
    $shortcut.IconLocation = $iconPath + ',0'
    $shortcut.WindowStyle = 1
    $shortcut.Save()
    $verified = $shell.CreateShortcut($shortcutPath)
    if ($verified.Arguments -ne $arguments -or $verified.TargetPath -ne $browserPath) {
        throw 'Shortcut verification failed.'
    }
    $mode = 'Browser app window'
} else {
    $Browser = 'DefaultBrowser'
    $shortcutPath = Join-Path $DesktopDirectory ($entryName + '.url')
    if (Test-Path -LiteralPath $shortcutPath) {
        $existingText = [IO.File]::ReadAllText($shortcutPath)
        if (-not $existingText.Contains('URL=' + $siteUrl.TrimEnd('/'))) {
            throw ('Another shortcut already uses this name: ' + $shortcutPath)
        }
    }
    $shortcutText = "[InternetShortcut]`r`nURL=$siteUrl`r`nIconFile=$iconPath`r`nIconIndex=0`r`n"
    [IO.File]::WriteAllText($shortcutPath, $shortcutText, (New-Object Text.UTF8Encoding($true)))
    $mode = 'Default browser tab'
}

[pscustomobject]@{
    Shortcut = $shortcutPath
    Browser = $Browser
    BrowserPath = $browserPath
    Mode = $mode
    Website = $siteUrl
    Icon = $iconPath
    UsesExistingBrowserProfile = $true
    NeedsInternet = $true
} | ConvertTo-Json
