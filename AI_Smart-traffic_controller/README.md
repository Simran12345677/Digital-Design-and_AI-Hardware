<img width="388" height="232" alt="n" src="https://github.com/user-attachments/assets/b00b16a5-4643-4dc8-aac7-a7f18fe39d0e" /><img width="266" height="152" alt="n1" src="https://github.com/user-attachments/assets/11111838-05b9-4565-b9e9-9f81eb9d2d47" />
<img width="1280" height="960" alt="IMG-20260517-WA0028" src="https://github.com/user-attachments/assets/5eefa793-e967-4c80-ba09-dde264b5519e" />
<img width="172" height="153" alt="a" src="https://github.com/user-attachments/assets/a917d919-124d-4c69-8743-b882158355d0" />


<img width="1600" height="738" alt="IMG-20260716-WA0002" src="https://github.com/user-attachments/assets/da8abe2c-20e0-4874-bf59-b4543497a713" />
<img width="531" height="345" alt="CP-camera" src="https://github.com/user-attachments/assets/67c4e5aa-222e-4836-a135-a439af526a5e" />




https://github.com/user-attachments/assets/7090c5cf-63d5-4617-8f56-9b2af44d69c4

 # AI-Driven Density-Based Smart Traffic Controller

A 4-lane traffic management prototype that uses computer vision and Arduino to give signal priority to the busiest lane, based on real-time vehicle density.

## 🚦 Problem
Fixed-timer signals give every lane the same green time, so empty roads get green while crowded lanes wait.

## ✨ Features
* Vehicle detection and counting for each of the 4 lanes
* Priority ordering: the busiest lane gets green first
* Dynamic green-light countdown on 7-segment displays
* Firebase real-time sync to a web dashboard
* Custom PCB for the signal and timer modules

## 🛠 Tech Stack & Hardware
* **Hardware:** Arduino Mega, CP Plus DVR with 4 cameras (V2), ESP32 camera (V1), 74HC595 shift registers, 7-segment displays, signal LEDs, custom PCB
* **Software:** Python, OpenCV, Arduino IDE
* **AI/Model:** Roboflow custom vehicle detection model
* **Cloud & UI:** Firebase, HTML dashboard

## ⚙️ System Architecture
`4 cameras → DVR → Python + OpenCV → Roboflow model → Priority logic → Arduino → Signals & timers`

1. **Live Feed:** The CP Plus DVR provides a live feed of all 4 lanes. The initial version used an ESP32 camera stream.
2. **Object Detection:** `traffic_vision.py` reads the feed and uses the Roboflow model to count vehicles in each lane.
3. **Priority Logic:** Lanes are ordered by vehicle count.
4. **Hardware Integration:** Data is sent to the Arduino over serial communication.
5. **Dynamic Timer:** `timer_logic.ino` sets the green duration (1 car = 5 seconds) and drives the countdown through the shift registers.
6. **Dashboard:** Signal status, traffic level and timers are shown live through Firebase.

## 📂 File Structure
* `traffic_vision.py`: Video handling, object detection and serial transmission
* `timer_logic.ino`: Serial input processing, signal states and 7-segment control
* `index.html`: Traffic control dashboard

## 🚀 Setup
1. Clone the repository:
   ```bash
   git clone https://github.com/Simran12345677/Density-Based-Traffic-light-system.git
   ```
2. Install the Python dependencies:
   ```bash
   pip install opencv-python inference-sdk pyserial
   ```
3. Upload `timer_logic.ino` to the Arduino Mega using the Arduino IDE.
4. In `traffic_vision.py`, set your Roboflow API key, camera stream URL and serial port. Do not commit your API key.
5. Run the system:
   ```bash
   python traffic_vision.py
   ```
6. Open `index.html` in a browser to view the dashboard.

## 🎥 Demo
| Version | Camera Setup | Video |
|---|---|---|
| V1 (initial prototype) | ESP32 camera stream | [Watch](https://drive.google.com/file/d/1E78OF8NSxBRRu4dislRvt4L5Odqq9v7Q/view?usp=sharing) |
| V2 (upgraded) | CP Plus cameras with DVR | [Watch](https://drive.google.com/file/d/1a5QoP4C6ZifVLQAJPuQkRnc-UJTovaHW/view?usp=sharing) |

## 🔭 Future Scope
* Interconnected cameras and coordinated priority across junctions
* Emergency vehicle priority
