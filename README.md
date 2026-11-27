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
```

# Setup & Installation
Requirements:
1. Raspberry pi pico 2W
2. 128x64 OLED display
3. 5 push buttons
4. Windows computer
5. USB data cable
6. Visual Studio Code
7. PlatformIO IDE extension

**1. Clone the repository**

  clone the repository using command:
    
  git clone https://github.com/YOUR_USERNAME/copy-pocket.git

  Open the downloaded project folder in Visual Studio Code.

**2.Build and upload the firmware**

1.Install the PlatformIO IDE extension in VS Code.

2.Connect the Raspberry Pi Pico 2 W to your computer.

3.Open the project in VS Code.

4.Allow PlatformIO to install the required dependencies.

5.Click Upload in the PlatformIO toolbar to compile and upload the firmware.

**3.Connect the hardware**

Connect OLED display, and the five pushbuttons to the Pico 2W according to the wiring provided in this repository.

**4.Run the Windows Helper**

This helps your laptop share information about the clipboard to the raspberry pi pico.

Open Powershell in the project directory and execute:

powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File ".\data\CopyPocket.ps1"

If your Pico is connected to a different COM port, update the COM port in CopyPocket.ps1 accordingly.

**5.Using CopyPocket**

Once the firmware is uploaded and the Windows helper is running:

1. Copy some text on your computer.

2. Hold one of the 1-4 buttons for around 2 seconds to save the clipboard into that slot

3. Short press buttons 1-4 to retrieve and recall the particular slot.


<img width="566" height="492" alt="image" src="https://github.com/user-attachments/assets/7aba37c5-2d68-4f95-a273-69c055450a32" />


4. Press button 5 to paste t he selected slot into the focused text field.

**THE WINDOWS HELPER MUST REMAIN RUNNING WHILE YOU USE COPY POCKET.**
