#!/usr/bin/env python3

import spidev
import time
import numpy as np

class adxl343:
    ''' Enables communication between the raspberry pi and the ADXL343 board from Sparkfun '''
    def __init__(self,spi_device=0, ce_pin=0, speed=1000000): 
        """
        spi_device: there are two spi ports. It is most common to use port 0. 
        ce_pin: there are two CE pins that are automatically controlled by the pi. 
        speed: the speed for the spi clock is specified here. used to limit spi speed. 
        """
        self.spi = spidev.SpiDev()
        self.spi.open(spi_device, ce_pin)
        self.spi.max_speed_hz = speed   # Sets the maximum speed of the SPI link 
        self.spi.mode = 0b11            # Sets the spi clock phase and polarity to mode 3
        time.sleep(0.5)
        val = self.get_device_id()
        if (self.get_device_id() == '0xe5'):
            self.enable()
            print("found ADXL343")
        else:
            print(val)
            print("Device ID Incorrect")

    def read_register(self, address):
        address = address | 0x80                     # Set the read mode 
        read_bytes = self.spi.xfer2([address,0x00])  # Send the register address and a dummy byte to clock back data
        return (read_bytes[1])

    def write_register(self, address, data):
        self.spi.xfer2([address,data])
        return(0)
            
    def enable(self):
        self.write_register(0x2D, 0x08)
        enableStatus = self.read_register(0x2E)
        return enableStatus
    
    def get_device_id(self):
        val = self.read_register(0x00)
        val = hex(val)
        return val
        

    def read_x_axis(self):
        """ Read the two bytes for the axis, return a floating point g value on a +/-2g scale. """
        xd1 = self.read_register(0x32)
        xd2 = self.read_register(0x33)
        xd = np.int16(((xd1 << 8) | (xd2)))/256
        return xd * 0.0039
        
    def read_y_axis(self):
        """ Read the two bytes for the axis, return a floating point g value on a +/-2g scale. """
        yd1 = self.read_register(0x34)
        yd2 = self.read_register(0x35)
        yd = np.int16(((yd1 << 8) | (yd2))) /256
        return yd * 0.0039 

    def read_z_axis(self):
        """ Read the two bytes for the axis, return a floating point g value on a +/-2g scale. """
        zd1 = self.read_register(0x36)
        zd2 = self.read_register(0x37)
        zd = (zd1 << 8) | (zd2)
        if 1 & zd<<15:
            zd -= zd<<16
        return zd/256 * 0.0039
    
if  __name__ == "__main__":
    sensor = adxl343()
    while 1:
        print(f"{sensor.read_x_axis():.2f}, {sensor.read_y_axis():.2f}, {sensor.read_z_axis():.2f}")
