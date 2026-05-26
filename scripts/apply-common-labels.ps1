param(
    [Parameter(Mandatory = $true)]
    [string]$Repo
)

$ErrorActionPreference = "Stop"

$labels = @(
    @{Name="bug"; Color="d73a4a"; Desc="Something does not work correctly"},
    @{Name="enhancement"; Color="a2eeef"; Desc="New feature or improvement"},
    @{Name="documentation"; Color="0075ca"; Desc="Documentation changes"},
    @{Name="good first issue"; Color="7057ff"; Desc="Good for a first contribution"},
    @{Name="learning"; Color="fbca04"; Desc="Coursework or learning task"},
    @{Name="question"; Color="d876e3"; Desc="Needs discussion"},
    @{Name="blocked"; Color="b60205"; Desc="Cannot continue until another problem is solved"},
    @{Name="release"; Color="0e8a16"; Desc="Version or publishing work"}
)

foreach ($label in $labels) {
    gh label create $label.Name --repo $Repo --color $label.Color --description $label.Desc 2>$null
}

Write-Host "Common labels applied to $Repo"
