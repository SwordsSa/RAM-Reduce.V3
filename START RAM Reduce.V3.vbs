Option Explicit

Dim shell, fso, scriptDir, ps1Path, cmd
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
ps1Path = fso.BuildPath(scriptDir, "Smart_RAM_Guardian.ps1")

If Not fso.FileExists(ps1Path) Then
    MsgBox "Smart RAM Guardian could not find its application file." & vbCrLf & vbCrLf & _
           "Please keep Smart_RAM_Guardian.ps1 in the same folder.", 16, "Smart RAM Guardian"
    WScript.Quit 1
End If

cmd = "powershell.exe -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File " & Chr(34) & ps1Path & Chr(34)
shell.Run cmd, 0, False

Set fso = Nothing
Set shell = Nothing
