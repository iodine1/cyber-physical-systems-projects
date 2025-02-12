#!/usr/bin/env python3

import paho.mqtt.client as mqtt
import time

from adxl343 import adxl343
from lps331ap import lps331
from led_driver import Led_Driver

# White Bar Code Label Number on Each Raspberry Pi
sensor_id = 999475
temperature = 21
pressure = 31
x_acceleration = 0.001
y_acceleration = 0.002
z_acceleration = 1.001
led = Led_Driver(18)

def on_message(client, userdata, message):
    text = message.payload.decode('UTF-8')

    if message.topic == f"sensors/{sensor_id}/led/frequency":
        led.change_frequency(int(text))


    if message.topic == f"sensors/{sensor_id}/led/duty":
        led.on(int(text))

    print("topic:", message.topic)
    print("message:", text)

def on_connect(client,userdata,flags,rc):
    topics = [(f"sensors/{sensor_id}/led/duty",0),(f"sensors/{sensor_id}/led/frequency",0)]
    client.subscribe(topics)


sensor1 = lps331()
sensor2 = adxl343()


# temperature = sensor1.read_temperature()
# pressure = sensor1.read_pressure()
# x_acceleration = sensor2.read_x_axis()
# y_acceleration = sensor2.read_y_axis()
# z_acceleration = sensor2.read_z_axis()
    
client = mqtt.Client()
client.on_message=on_message
client.on_connect=on_connect
client.connect("pivot.iuiot.org")
client.loop_start()


while(1):

    print("Publish Temperature, Pressure, and Accelerometer Data")

    temperature = sensor1.read_temperature()
    client.publish(f"sensors/{sensor_id}/temperature",f"{temperature}")

    pressure = sensor1.read_pressure()
    client.publish(f"sensors/{sensor_id}/pressure",f"{pressure}")

    x_acceleration = sensor2.read_x_axis()
    client.publish(f"sensors/{sensor_id}/accel/x",f"{x_acceleration}")

    y_acceleration = sensor2.read_y_axis()
    client.publish(f"sensors/{sensor_id}/accel/y",f"{y_acceleration}")

    z_acceleration = sensor2.read_z_axis()
    client.publish(f"sensors/{sensor_id}/accel/z",f"{z_acceleration}")
    time.sleep(5)

    # topics = [(f"sensors/{sensor_id}/led/duty",0),(f"sensors/{sensor_id}/led/frequency",0)]
    # client.publish(f"sensors/{sensor_id}/led/duty")
    # client.publish(f"sensors/{sensor_id}/led/frequency")
