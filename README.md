# eBox Lite PCB Upgrade

This is an esp32-c3 based upgrade for eBox Lite filament dryers. The upgrade is designed to replace the original controller with a more advanced one that can control the heating element, fan and display the current temperature and humidity. This hardware was designed to work with esphome and home assistant. 

The esp32 was chosen over an esp8266 mainly just to keep my designs similar. If you have used an esp8266, this is no different.

Both fans should never be used at once. The additional fan header is meant to serve as a replacement for the original 24v fan. The 4 pin fan header is meant to be used with a 24v pwm fan.

[Purchase PCB Here](https://shop.silocitylabs.com/products/ebox-lite-smart-pcb-esp32-conversion)
<!-- [Install Video](https://www.youtube.com/watch?v=-EcRqxpuliQ) -->

## TODO:

- [x] Schematic
- [x] PCB Design
- [ ] Base Config
- [ ] AHT21 Reading
- [ ] Display Output
- [ ] Button Controls
- [ ] Add Images to Repo
- [ ] Get "Made for ESPHOME" approved
- [ ] Work on Custom Mode
- [ ] Heating Element Control
- [ ] NTC Calibration
- [ ] NTC/AHT Toggle or substitution
- [ ] Test PWM Fan Mode, seperate header
- [ ] Test Fan Frequency Switching for Speed control of regular DC Fan
- [ ] Github Pipeline
- [ ] OSHWA Certification

## Pins

-------------------
| XIAO Pin | Pin | Function | Description |
| --- | --- | --- | --- |
| D0 | GPIO2 | Fan 1 | Original 24v Fan |
| D | GPIO21 | Fan 2 | 4 pin PWM fan |
| D2 | GPIO4 | 10k NTC | OEM Temp sensor |
| D3 | GPIO5 | Heat Element | NPN for heating element |
| D4 | GPIO6 | i2c SDA | Shared Bus |
| D5 | GPIO7 | i2c SCL | Shared Bus |
| D9 | GPIO9 | BTN pwr | Power Button |
| D10 | GPIO10 | BTN mode | Mode Button |
| D7 | GPIO20 | BTN up | Up Button |
| D8 | GPIO8 | BTN down | Down Button |


## i2c Devices

- 128x32 OLED Display - Address 0x3C
- AHT 21 Sensor - Address 0x38

## Modes

Chamber temps for materials

-------------------
| Mode | Temp | Humidity | Time |
| --- | --- | --- | --- |
| Idle | 0 | 0 | 0 |
| PLA | 45 | 20 | 4h |
| PETG | 60 | 20 | 4h |
| ABS | 65 | 20 | 4h |
| Custom |  |  |  |

## Images

<!-- ![PCB Front](https://shop.silocitylabs.com/cdn/shop/files/dikale-esp32-pcb-front.webp "PCB Front")
![PCB Back](https://shop.silocitylabs.com/cdn/shop/files/dikale-esp32-pcb-back.webp "PCB Back")
![Compatible Dryer](https://shop.silocitylabs.com/cdn/shop/files/compatible-dikale-unit.jpg "Compatible Dryer") -->

## License

This project is licensed under the Creative Commons Attribution-ShareAlike 4.0 International License - see the [LICENSE.md](LICENSE.md) file for details
