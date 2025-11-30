@echo off
cd %~dp0

:: -- Startup checks --
if not exist ".venv/" ( goto :venv_missing )
if not exist "svcl.exe" ( goto :svcl_missing )

echo CAUTION! Make sure your radio is turned OFF before continuing.
pause

:: -- Settings --
:: DigiRig serial port name "COMx"
set port=COM20
:: GUID of your PC mic. Should start with "{0.0.1.00000000}"
set pc_mic="{0.0.1.00000000}.{504adf44-7e0b-481c-80f4-cec410c15d6b}"
:: GUID of your PC speaker/headphones. Should start with "{0.0.0.00000000}"
set pc_speaker="{0.0.0.00000000}.{2375d1ed-a06d-4ff3-b2af-073765c52991}"
:: GUID of DigiRig output to the radio. Should start with "{0.0.0.00000000}"
set radio_afin="{0.0.0.00000000}.{08329597-0f19-4e6e-8b6c-d21603f07022}"
:: GUID of DigiRig input from the radio. Should start with "{0.0.1.00000000}"
set radio_afout="{0.0.1.00000000}.{8fe7169f-a7c3-4dc2-a636-6fbeb4613acd}"

:: -- Exec --
:: Clean start
echo Configuring audio devices...
svcl /SetListenToThisDevice %radio_afout% 0
svcl /SetListenToThisDevice %pc_mic% 0

:: Configure inupt to listen to radio AF output on PC speakers
svcl /SetPlaybackThroughDevice %radio_afout% %pc_speaker%
svcl /SetListenToThisDevice %radio_afout% 1

:: Configure forwarding of PC mic to radio AF input
svcl /SetPlaybackThroughDevice %pc_mic% %radio_afin%
svcl /SetListenToThisDevice %pc_mic% 1

:: Start PTT tool
call .venv\Scripts\activate
python ptt.py %port%

:: Revert audio device settings
echo Reverting audio device config...
svcl /SetListenToThisDevice %radio_afout% 0
svcl /SetListenToThisDevice %pc_mic% 0

echo Done!
goto :EOF

:venv_missing
echo Missing ".venv" folder. Please see readme on how to install it.
goto :EOF

:svcl_missing
echo Missing "svcl.exe" program. Please see readme on how to install it.
goto :EOF