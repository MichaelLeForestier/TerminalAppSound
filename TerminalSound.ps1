Add-Type @"
using System;
using System.Runtime.InteropServices;

public class WinAPI {
    [DllImport("user32.dll")]
    public static extern IntPtr GetForegroundWindow();

    [DllImport("user32.dll")]
    public static extern int GetWindowText(IntPtr hWnd, System.Text.StringBuilder text, int count);

    [DllImport("user32.dll")]
    public static extern bool IsIconic(IntPtr hWnd);
}
"@

Add-Type -AssemblyName PresentationCore

# ---- CHANGE THIS TO YOUR MP3 PATH ----
$soundFile = "C:\Testers\TerminalAppSound\sound.mp3"
# ---------------------------------------

# ---- CHANGE THIS TO MATCH YOUR WINDOW TITLE ----
$titleFilter = "*Api.exe"
# -------------------------------------------------

$player = New-Object System.Windows.Media.MediaPlayer
$lastHwnd = [IntPtr]::Zero
$wasMinimized = $false

function Play-Sound {
    $player.Close()
    $player.Open([uri]$soundFile)
    $player.Play()
    Start-Sleep -Milliseconds 200
}

while ($true) {
    $hwnd = [WinAPI]::GetForegroundWindow()
    $isMinimized = [WinAPI]::IsIconic($hwnd)
    $sb = New-Object System.Text.StringBuilder 256
    [WinAPI]::GetWindowText($hwnd, $sb, 256) | Out-Null
    $title = $sb.ToString()

    $isTarget = $title -like $titleFilter

    if ($isTarget -and -not $isMinimized) {
        if ($hwnd -ne $lastHwnd -or $wasMinimized) {
            Play-Sound
        }
        $lastHwnd = $hwnd
        $wasMinimized = $false
    }
    elseif ($isTarget -and $isMinimized) {
        $wasMinimized = $true
    }
    elseif (-not $isTarget) {
        $lastHwnd = [IntPtr]::Zero
    }

    Start-Sleep -Milliseconds 300
}