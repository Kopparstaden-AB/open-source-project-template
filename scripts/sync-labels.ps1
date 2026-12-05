# SPDX-FileCopyrightText: 2026 Kopparstaden AB
#
# SPDX-License-Identifier: EUPL-1.2

[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string[]]$Repository,

    [switch]$Apply
)

$ErrorActionPreference = "Stop"

$labelFile = Join-Path $PSScriptRoot "../.github/labels.json"
$labels = Get-Content $labelFile -Raw | ConvertFrom-Json

$legacyNames = @{
    "Kind/Bug"     = "bug"
    "Kind/Feature" = "enhancement"
}

foreach ($repo in $Repository) {

    Write-Host "`nRepository: $repo" -ForegroundColor Cyan

    $json = gh label list `
        --repo $repo `
        --limit 1000 `
        --json name,color,description

    if ($LASTEXITCODE -ne 0) {
        throw "Failed to retrieve labels from $repo"
    }

    $existing = @(
        ($json -join "`n") | ConvertFrom-Json
    )

    foreach ($label in $labels) {

        $current = $existing |
            Where-Object { $_.name -eq $label.name } |
            Select-Object -First 1

        if (-not $current -and
            $legacyNames.ContainsKey($label.name)) {

            $current = $existing |
                Where-Object {
                    $_.name -eq $legacyNames[$label.name]
                } |
                Select-Object -First 1
        }

        if (-not $current) {

            Write-Host "CREATE: $($label.name)" `
                -ForegroundColor Green

            if ($Apply) {
                gh label create $label.name `
                    --repo $repo `
                    --color $label.color `
                    --description $label.description

                if ($LASTEXITCODE -ne 0) {
                    throw "Failed to create $($label.name)"
                }
            }

        } elseif (
            $current.name -cne $label.name -or
            $current.color -ne $label.color -or
            $current.description -cne $label.description
        ) {

            Write-Host "UPDATE: $($current.name) -> $($label.name)" `
                -ForegroundColor Yellow

            if ($Apply) {
                gh label edit $current.name `
                    --repo $repo `
                    --name $label.name `
                    --color $label.color `
                    --description $label.description

                if ($LASTEXITCODE -ne 0) {
                    throw "Failed to update $($label.name)"
                }
            }

        } else {

            Write-Host "OK: $($label.name)" `
                -ForegroundColor DarkGray
        }
    }
}

if (-not $Apply) {
    Write-Host "`nDry-run only. No labels were modified." `
        -ForegroundColor Cyan
}
