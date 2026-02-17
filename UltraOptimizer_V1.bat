@echo off
:: --- DISABLE POWER THROTTLING ---
:: This prevents Windows from 'parking' your i3 cores during gaming.
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v "PowerThrottlingOff" /t REG_DWORD /d 1 /f

:: --- VRAM 'SPOOFING' (Intel GMM) ---
:: This tricks games into seeing 512MB or 1GB of dedicated VRAM instead of 128MB.
:: This fixes "Out of Video Memory" crashes in GTA/Fortnite.
reg add "HKLM\SOFTWARE\Intel\GMM" /v "DedicatedSegmentSize" /t REG_DWORD /d 512 /f

:: --- WIN32 PRIORITY SEPARATION ---
:: Gives the 'Foreground' game more CPU cycles than background apps.
:: Hex 16 (Decimal 22) or Hex 26 (Decimal 38) are the sweet spots.
reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v "Win32PrioritySeparation" /t REG_DWORD /d 26 /f

:: --- DISABLE DYNAMIC TICK ---
:: Reduces micro-stuttering by stopping the timer from changing frequency.
bcdedit /set disabledynamictick yes
echo Advanced Hardware Tweaks Applied!
pause