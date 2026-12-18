$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$mode = $args[0]
try {
    if (-not (Test-Path (Join-Path $here 'Game.rgss3a'))) {
        throw 'Game.rgss3a not found. Put these files next to Game.exe.'
    }
    $src = [IO.File]::ReadAllText((Join-Path $here 'BlackSoulsPatcher.cs'))
    Add-Type -TypeDefinition $src -Language CSharp
    if ($mode -eq 'uninstall') {
        Write-Host ([KGTrainer.BlackSouls.BlackSoulsPatcher]::Uninstall($here))
    } else {
        $s = [IO.File]::ReadAllBytes((Join-Path $here 'kg_menu.rb'))
        Write-Host ([KGTrainer.BlackSouls.BlackSoulsPatcher]::Install($here, $s))
        Write-Host 'Start the game and press INSERT on the map.'
    }
} catch {
    Write-Host ('Error: ' + $_.Exception.Message) -ForegroundColor Red
}
