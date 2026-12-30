# eBox Lite PCB Upgrade

This is a Seeed XIAO ESP32-C3 or ESP32-C6 based upgrade for eBox Lite filament dryers. The upgrade is designed to replace the original controller with a more advanced one that can control the heating element, fan and display the current temperature and humidity. This hardware was designed to work with esphome and home assistant. 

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
- [x] NTC/AHT Toggle or substitution
- [ ] Test PWM Fan Mode, seperate header
- [ ] Test Fan Frequency Switching for Speed control of regular DC Fan
- [x] Github Pipeline
- [ ] OSHWA Certification

## Building

Run `make setup` once to install ESPHome, then use the commands for your board. Flashing uses `/dev/ttyACM0`.

| Board | Config | Validate | Build | Flash | Output |
| --- | --- | --- | --- | --- | --- |
| XIAO ESP32-C3 | `config.yaml` | `make config` | `make build` | `make flash` | `firmware.bin` |
| XIAO ESP32-C6 | `config-c6.yaml` | `make config-c6` | `make build-c6` | `make flash-c6` | `firmware-c6.bin` |

## Pins

-------------------
| XIAO Pin | C3 Pin | C6 Pin | Function | Description |
| --- | --- | --- | --- | --- |
| D0 | GPIO2 | GPIO0 | Fan 1 | Original 24v Fan |
| D6 | GPIO21 | GPIO16 | Fan 2 | 4 pin PWM fan |
| D2 | GPIO4 | GPIO2 | 100k NTC | OEM Temp sensor |
| D3 | GPIO5 | GPIO21 | Heat Element | NPN for heating element |
| D4 | GPIO6 | GPIO22 | i2c SDA | Shared Bus |
| D5 | GPIO7 | GPIO23 | i2c SCL | Shared Bus |
| D9 | GPIO9 | GPIO20 | BTN pwr | Power Button |
| D10 | GPIO10 | GPIO18 | BTN mode | Mode Button |
| D7 | GPIO20 | GPIO17 | BTN up | Up Button |
| D8 | GPIO8 | GPIO19 | BTN down | Down Button |


## i2c Devices

- 128x64 OLED Display - Address 0x3C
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

This project is licensed under the Creative Commons Attribution-ShareAlike 4.0 International License - see the [LICENSE](LICENSE) file for details
