$ZeroCount = 0
$DialSize = 100
$DialPositionAbsolute = 50

$AOCInput = Get-Content -Path 'aoc25-01-01-input.txt'

foreach ($Line in $AOCInput.Split()) {
    if ($Line -match '(?<Direction>[LR])(?<Amount>\d+)') {
        $Movement = if ($Matches.Direction -eq 'L') {
            -($Matches.Amount)
        } else {
            $Matches.Amount
        }

        $DialPositionAbsolute += $Movement

        $DialFacePosition = (($DialPositionAbsolute % $DialSize) + $DialSize) % $DialSize

        if ($DialFacePosition -eq 0) {
            $ZeroCount++
        }
    }
}

$ZeroCount
