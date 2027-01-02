$PATH_CODING     = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot  ".." ".."))
$PATH_DOTFILES   = Join-Path $PATH_CODING   "dotfiles"
$PATH_OMP        = Join-Path $PATH_DOTFILES "oh-my-posh"
$PATH_OMP_CONFIG = Join-Path $PATH_OMP      "custom-theme.omp.toml"

oh-my-posh init pwsh --config $PATH_OMP_CONFIG | Invoke-Expression

$PSStyle.FileInfo.Directory = ""

Import-Module PSReadLine
Import-Module PSFzf
Import-Module Terminal-Icons

Set-PSReadLineOption -BellStyle None
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle InlineView 
Set-PSReadLineKeyHandler -Key Tab -ScriptBlock { Invoke-FzfTabCompletion }
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

Set-PSFzfOption `
    -PSReadlineChordProvider 'Ctrl+t' `
    -PSReadlineChordReverseHistory 'Ctrl+r' `
    -PSReadlineChordSetLocation 'Alt+c' `
    -PSReadlineChordReverseHistoryArgs 'Alt+a'

Invoke-Expression (zoxide init powershell | Out-String)

function Update-OpamEnv()
{
    (& opam env --switch=default) -split '\r?\n' | ForEach-Object { Invoke-Expression $_ }
}

Update-OpamEnv
