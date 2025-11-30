import argparse
import serial
from datetime import datetime
from pynput import keyboard

ptt_active = False
serial_port : serial.Serial | None = None

def change_state(state: bool) -> None:
    global ptt_active
    if serial_port is not None and ptt_active != state:
        ptt_active = state
        serial_port.rts = state
        print(f"{datetime.now():%d.%m.%Y %H:%M:%S} {'ON AIR!' if state else 'off air'}")

def on_press(key, injected):
    global ptt_active
    try:
        if key == keyboard.Key.f1 and not injected:
            change_state(True)
    except AttributeError:
        serial_port.rts = False
        print(f"special key {key} pressed")

def on_release(key, injected):
    global ptt_active
    if key == keyboard.Key.f1:
        change_state(False)
    if key == keyboard.Key.esc:
        serial_port.rts = False
        print('Closing...')
        return False

if __name__ == '__main__':
    # Command line arguments
    parser = argparse.ArgumentParser()
    parser.add_argument('port', help='Serial port to use for signaling to the radio')
    args = parser.parse_args()

    # Open serial port
    print(f"Opening {args.port}...")
    serial_port = serial.Serial(args.port)
    serial_port.rts = False
    print('Ready. Push [F1] to PTT, or [ESC] to close')
    try:
        with keyboard.Listener(on_press=on_press, on_release=on_release) as listener:
            listener.join()
    except Exception as e:
        serial_port.rts = False
        print(f"Aborting due to error: {e}")