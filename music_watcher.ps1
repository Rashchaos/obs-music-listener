Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Media.Control.GlobalSystemMediaTransportControlsSessionManager, Windows.Media.Control, ContentType = WindowsRuntime]

$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1'
})[0]

function Await($WinRtTask, $ResultType) {
    $asTask = $asTaskGeneric.MakeGenericMethod($ResultType)
    $netTask = $asTask.Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
    $netTask.Result
}

$manager = Await ([Windows.Media.Control.GlobalSystemMediaTransportControlsSessionManager]::RequestAsync()) ([Windows.Media.Control.GlobalSystemMediaTransportControlsSessionManager])
$outFile = Join-Path $PSScriptRoot "now_playing.txt"
$lastText = ""

while ($true) {
    $currentText = ""
    $session = $manager.GetCurrentSession()
    if ($session -ne $null) {
        $info = $session.GetPlaybackInfo()
        # Записываем трек только когда он реально играет (статус 4 = Playing)
        if ($info.PlaybackStatus -eq 4) {
            try {
                $props = Await ($session.TryGetMediaPropertiesAsync()) ([Windows.Media.Control.GlobalSystemMediaTransportControlsSessionMediaProperties])
                if ($props.Artist -and $props.Title) {
                    $currentText = "$($props.Artist) - $($props.Title)"
                } elseif ($props.Title) {
                    $currentText = "$($props.Title)"
                }
            } catch {}
        }
    }

    if ($currentText -ne $lastText) {
        [System.IO.File]::WriteAllText($outFile, $currentText, [System.Text.UTF8Encoding]::new($false))
        $lastText = $currentText
    }

    Start-Sleep -Seconds 2
}
