$ZeroCount = 0
$DialSize = 100
$DialPositionAbsolute = 50

$AOCInput = Get-Content -Path 'aoc25-01-01-input.txt'

foreach ($Line in $AOCInput.Split()) {
    if ($Line -match '(?<Direction>[LR])(?<Amount>\d+)') {
        if ($Matches.Direction -eq 'L') {
            $CycleStart = [math]::Ceiling($DialPositionAbsolute / $DialSize)
            $DialPositionAbsolute -= $Matches.Amount
            $CycleEnd   = [math]::Ceiling($DialPositionAbsolute / $DialSize)
        } else {
            $CycleStart = [math]::Floor($DialPositionAbsolute / $DialSize)
            $DialPositionAbsolute += $Matches.Amount
            $CycleEnd   = [math]::Floor($DialPositionAbsolute / $DialSize)
        }

        $ZeroCount += [math]::Abs($CycleEnd - $CycleStart)
    }
}

$ZeroCount
