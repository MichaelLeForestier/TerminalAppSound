Create a folder C:\Testers\TerminalAppSound

Place your mp3 sound and the ps1 file in this directory



    Directory: C:\Testers\TerminalAppSound


Mode                LastWriteTime         Length Name
----                -------------         ------ ----
-a----       13/03/2026     12:34          98064   sound.mp3
-a----       13/03/2026     14:57           1568 󰞷  TerminalSound.ps1

STEPS: 

- Press Win + R, type taskschd.msc, hit Enter
- Click Create Basic Task on the right
- Fill in:

        Name: TerminalSound
        Trigger: When I log on
        Action: Start a program


- For the program settings:

    Program: powershell.exe
    Arguments: -WindowStyle Hidden -ExecutionPolicy Bypass -File "C:\Testers\TerminalAppSound\TerminalSound.ps1"
    Start in: C:\Testers\TerminalAppSound


- Click Finish
- Find the task in the list, right-click it → Properties → check "Run with highest privileges"
- Click OK

Test it without restarting by right-clicking the task → Run