$PATH_CODING     = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot  ".." ".."))
$PATH_DOTFILES   = Join-Path $PATH_CODING   "dotfiles"
$PATH_OMP        = Join-Path $PATH_DOTFILES "oh-my-posh"
$PATH_OMP_CONFIG = Join-Path $PATH_OMP      "custom-theme.omp.toml"

oh-my-posh init pwsh --config $PATH_OMP_CONFIG | Invoke-Expression

$PSStyle.FileInfo.Directory = ""
