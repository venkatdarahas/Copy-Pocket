# Copy-Pocket
Copy Pocket allows users to save the copied pieces of text from their computer's clipboard into 4 different slots and allow them to retrieve the copied text using buttons.


# DEMO

<img width="612" height="572" alt="image" src="https://github.com/user-attachments/assets/22513776-3f6f-4943-ad06-907cb39a4f49" />



# Features:

Save: Hold one of the first four buttons to save the current clipboard contents into that slot.

Load: Short-press one of the first four buttons to retrieve the text stored in that slot.

Paste: Press the fifth button to paste the selected slot into the currently focused application.

Preview: The OLED displays a preview of the text stored in each slot.

Status: The screen displays messages to help me know what the device is doing.

The clipboard slots are saved in the computer's windows Helper Program's memory


# Hardware Used:
1. Raspberry Pico 2W
2. SSD1306 128×64 OLED display
3. 5 Pushbuttons
4. Breadboard & jumper wires


<img width="1177" height="722" alt="image" src="https://github.com/user-attachments/assets/da141a74-bd4b-46b9-b689-ed5462d0247b" />


# Hardware Overview:
The Copy Pocket currently does not use any custom PCB, or a 3D printed body of any kind. It is currently a breadboard prototype connected with jumper wires.

**WIRING DIAGRAM**

<img width="765" height="642" alt="image" src="https://github.com/user-attachments/assets/a6667a8f-7aa2-4dc4-a7b0-6ebd302c3a4b" />

## Repository Structure

```text
Copy-Pocket/
├── src/
│   └── main.cpp
├── data/
│   └── CopyPocket.ps1
├── platformio.ini
├── README.md
└── LICENSE
