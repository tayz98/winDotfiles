# Oh-My-Posh:
oh-my-posh init pwsh --config 'C:\Users\blank\configFiles\myconfig.omp.json' | Invoke-Expression
#Zoxide:
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# Git-Completion:
Import-Module git-completion

# Tab-Completion:
Set-PSReadLineOption -PredictionSource HistoryAndPlugin
Set-PSReadLineOption -PredictionViewStyle InlineView
Set-PSReadLineOption -EditMode Windows
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# LSD:
Remove-Item Alias:ls -ErrorAction SilentlyContinue
function ls  { lsd $args }
function ll  { lsd -l $args }
function la  { lsd -la $args }
function lt  { lsd --tree $args }   # tree view

# FZF:
Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'
Set-PSReadLineKeyHandler -Key Tab -ScriptBlock { Invoke-FzfTabCompletion }