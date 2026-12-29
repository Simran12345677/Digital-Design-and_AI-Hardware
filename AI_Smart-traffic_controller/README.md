<img width="388" height="232" alt="n" src="https://github.com/user-attachments/assets/b00b16a5-4643-4dc8-aac7-a7f18fe39d0e" /><img width="266" height="152" alt="n1" src="https://github.com/user-attachments/assets/11111838-05b9-4565-b9e9-9f81eb9d2d47" />
<img width="1280" height="960" alt="IMG-20260517-WA0028" src="https://github.com/user-attachments/assets/5eefa793-e967-4c80-ba09-dde264b5519e" />
<img width="172" height="153" alt="a" src="https://github.com/user-attachments/assets/a917d919-124d-4c69-8743-b882158355d0" />


<img width="1600" height="738" alt="IMG-20260716-WA0002" src="https://github.com/user-attachments/assets/da8abe2c-20e0-4874-bf59-b4543497a713" />
<img width="531" height="345" alt="CP-camera" src="https://github.com/user-attachments/assets/67c4e5aa-222e-4836-a135-a439af526a5e" />




https://github.com/user-attachments/assets/7090c5cf-63d5-4617-8f56-9b2af44d69c4


  
# AI-Driven Density-Based Smart Traffic Controller

An intelligent traffic management system that uses Computer Vision and Arduino to dynamically adjust traffic light timers based on real-time vehicle density.

## 🛠 Tech Stack & Hardware
* **Hardware:** Arduino Mega, ESP32 (IP Camera Stream), 74HC595 Shift Register, 7-Segment Display
* **Software:** Python, OpenCV, Arduino IDE
* **AI/Model:** Roboflow Inference API (Custom Car Detection Model)

## ⚙️ System Architecture & Logic
1. **Live Feed:** ESP32 captures and streams the live video feed of the road intersection.
2. **Object Detection:** A Python script (`traffic_vision.py`) fetches the stream and runs inference using a custom-trained Roboflow model to detect and count the number of cars present.
3. **Hardware Integration:** The live car count is transmitted to the Arduino board via Serial communication (e.g., `CARS:3`).
4. **Dynamic Timer Allocation:** The Arduino (`timer_logic.ino`) scales the green light duration dynamically (`1 Car = 5 seconds`) and drives a hardware countdown using a shift-register and 7-segment display mechanism


## 📂 File Structure
* `traffic_vision.py`: Handles video streaming, API calls for object detection, and serial transmission.
* `timer_logic.ino`: Embedded C++ script for processing serial inputs, state management, and 7-segment hardware execution.
