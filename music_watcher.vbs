Set WshShell = CreateObject("WScript.Shell")
Set FSO = CreateObject("Scripting.FileSystemObject")
Set WMI = GetObject("winmgmts:\\.\root\cimv2")

scriptDir = FSO.GetParentFolderName(WScript.ScriptFullName)
psScript = FSO.BuildPath(scriptDir, "music_watcher.ps1")
musicRunning = False

Do
    Set obsList = WMI.ExecQuery("SELECT ProcessId FROM Win32_Process WHERE Name = 'obs64.exe'")
    obsIsRunning = (obsList.Count > 0)

    If obsIsRunning And Not musicRunning Then
        WshShell.CurrentDirectory = scriptDir
        WshShell.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -File """ & psScript & """", 0, False
        musicRunning = True
    End If

    If Not obsIsRunning And musicRunning Then
        Set psList = WMI.ExecQuery("SELECT ProcessId, CommandLine FROM Win32_Process WHERE Name = 'powershell.exe'")
        For Each proc In psList
            If InStr(LCase(proc.CommandLine), "music_watcher.ps1") > 0 Then
                proc.Terminate()
            End If
        Next
        musicRunning = False
    End If

    WScript.Sleep 2000
Loop
