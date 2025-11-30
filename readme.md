# ptt 
[![License](https://img.shields.io/github/license/islandcontroller/ptt)](LICENSE)

*Simple Python script to control the PTT on your DigiRig when operating on voice from your PC.*

<p align="center"><img src="cnx.drawio.svg" /></p>

## Installation
1. Download Python 3.14 (or newer) and install it on your system:

    https://www.python.org/ftp/python/3.14.0/python-3.14.0-amd64.exe

2. Grab a copy of this repo and extract the zip file to a folder of your choice

    https://github.com/islandcontroller/ptt/archive/refs/heads/master.zip

3. Download *SoundVolumeCommandLine*. Copy the `svcl.exe` into the folder you extracted.

    https://www.nirsoft.net/utils/sound_volume_command_line.html

## Usage
After installing the above mentioned utilities and extracting the repo into a folder, open a command line terminal in that folder. Use the following commands to create the Python environment and install the necessary modules:

    python -m venv .venv
    .venv\Scripts\activate
    pip install -r requirements.exe

Once installation is complete and successful, edit the `ptt.cmd` batch script using an editor of your choice. You need to adjust the configuration variables in the "Settings" sections to match your setup:

| Variable | Description |
|----------|-------------|
|`port`|DigiRig serial port name ("COMx") used for triggering the PTT|
|`pc_mic`|UUID of your PC's microphone device|
|`pc_speaker`|UUID of your PC's speakers or headphones device|
|`radio_afin`|UUID of the DigiRig's "speaker" output|
|`radio_afout`|UUID of the DigiRig's "microphone" input|

To find the UUIDs:
* Open the advanced audio settings (Settings -> Sound -> More sound settings) and double-click the device you want to inspect (e.g. "Speakers USB Audio Device" for the DigiRig). 
* Click on "Properties"
* In the properties window, select the "Details" tab
* Select "Children" from the dropdown menu

Playback device UUIDs usually start with `{0.0.0.00000000}`, whereas recording device UUIDs start with `{0.0.1.00000000}`

Save the edited batch script and start by double-clicking it!

## Licensing

If not stated otherwise, the contents of this project are licensed under The MIT License. The full license text is provided in the [`LICENSE`](LICENSE) file.

    SPDX-License-Identifier: MIT