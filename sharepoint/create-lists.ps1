# Creates the SharePoint lists and columns in sharepoint/lists.json on one site, signed in as you.
# Safe to run again: lists and columns that already exist are skipped. Written by nCode; do not edit.
#
# Needs the Microsoft Graph PowerShell SDK (https://learn.microsoft.com/en-us/powershell/microsoftgraph/installation):
#   Install-Module Microsoft.Graph -Scope CurrentUser -Repository PSGallery -Force
# Signs in with the delegated permission Sites.Manage.All, which does not need admin consent
# (https://learn.microsoft.com/en-us/graph/permissions-reference). You must be allowed to manage lists on the site.
#
# Run from the repository root:
#   ./sharepoint/create-lists.ps1 -SiteUrl https://contoso.sharepoint.com/sites/team
param(
  [Parameter(Mandatory = $true)][string]$SiteUrl
)
$ErrorActionPreference = 'Stop'

$spec = Get-Content -Raw -Path (Join-Path $PSScriptRoot 'lists.json') | ConvertFrom-Json
Connect-MgGraph -Scopes 'Sites.Manage.All'

# Site by URL: https://learn.microsoft.com/en-us/graph/api/site-getbypath
$uri = [Uri]$SiteUrl
$sitePath = $uri.AbsolutePath.TrimEnd('/')
$site = Invoke-MgGraphRequest -Method GET -Uri ("v1.0/sites/{0}{1}" -f $uri.Host, $(if ($sitePath) { ":$sitePath" } else { '' }))
$lists = "v1.0/sites/$($site.id)/lists"

# Column definitions: https://learn.microsoft.com/en-us/graph/api/resources/columndefinition
function ColumnDef($c) {
  $def = @{ name = ($c.name -replace '[^A-Za-z0-9_]', ''); displayName = $c.name }
  switch ($c.type) {
    'text' { $def.text = @{} }
    'note' { $def.text = @{ allowMultipleLines = $true } }
    'number' { $def.number = @{} }
    'boolean' { $def.boolean = @{} }
    'dateTime' { $def.dateTime = @{} }
    'choice' { $def.choice = @{ choices = @($c.choices) } }
  }
  return $def
}

# Get a list by title: https://learn.microsoft.com/en-us/graph/api/list-get
function GetList($name) {
  try {
    return Invoke-MgGraphRequest -Method GET -Uri "$lists/$([Uri]::EscapeDataString($name))?expand=columns"
  } catch {
    if ($_.Exception.Response.StatusCode.value__ -eq 404) { return $null }
    throw
  }
}

foreach ($l in $spec.lists) {
  $found = GetList $l.name
  if (-not $found) {
    # Create a list: https://learn.microsoft.com/en-us/graph/api/list-create
    $body = @{ displayName = $l.name; columns = @($l.columns | ForEach-Object { ColumnDef $_ }); list = @{ template = 'genericList' } }
    Invoke-MgGraphRequest -Method POST -Uri $lists -Body ($body | ConvertTo-Json -Depth 6) -ContentType 'application/json' | Out-Null
    Write-Host "created list $($l.name)"
    continue
  }
  Write-Host "list $($l.name) already exists"
  $have = @($found.columns | ForEach-Object { $_.displayName; $_.name })
  foreach ($c in $l.columns) {
    if ($have -contains $c.name) { Write-Host "  column $($c.name) already exists"; continue }
    # Create a column: https://learn.microsoft.com/en-us/graph/api/list-post-columns
    Invoke-MgGraphRequest -Method POST -Uri "$lists/$($found.id)/columns" -Body (ColumnDef $c | ConvertTo-Json -Depth 6) -ContentType 'application/json' | Out-Null
    Write-Host "  created column $($c.name)"
  }
}
Write-Host 'done'
