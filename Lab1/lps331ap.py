#!/usr/bin/env python3

import smbus
import sys
import time
import numpy as np

class lps331:
    ''' allows connection from Raspberry pi to I2C connected lps331 '''

    def __init__(self,raspberry_pi_i2c_port=1):
        self.i2c_port_number = raspberry_pi_i2c_port
        self.bus = smbus.SMBus(self.i2c_port_number)
        self.address = self.find_sensor()
        if (self.address == -1):
            print("Error: could not read from sensor at i2c address 0x5d")
            sys.exit()
        self.enable_sensor()
        
    def find_sensor(self):
        ''' read the whoami byte from i2c address 0x5d and confirm to be 0xbb '''
        # Return the address if found (0x5d) and 0 if not found
        data = bus.read_byte_data(0x5d, 0x0f)
        if (data == 0xbb):
            return (0x5d)
        else:
            return (0) 
           # if the sensor was not located on either bus, return -1

    def i2c_address(self):
        return(self.address)

    def sample_once(self):
        ''' Cause the sensor to sample one time '''
        address = 0x5d
        ctrl_reg1 = bus.read_byte_data(address,0x20)
        bus.write_byte_data(address,0x20,0x80|ctrl_reg1)
        ctrl_reg2 = bus.read_byte_data(address,0x21)
        bus.write_byte_data(address,0x21,0x01|ctrl_reg2)
        while (ctrl_reg2&0x01):
            ctrl_reg2 = bus.read_byte_data(address,0x21)        
    def read_temperature(self):
        ''' Sample, read temperature registers, and convert to Degrees C ''' 
        tempC = 0
        address = 0x5d
        temp_l = bus.read_byte_data(address,0x2b)
        temp_h = bus.read_byte_data(address,0x2c)
        print("Temperature Bytes 0x%02x 0x%02x"%(temp_h,temp_l))
        tempC = 42.5 + (np.int16((temp_h<<8) | temp_l))/480
        # @@@@ Your Code Here @@@@ 
        
        return(tempC)

    def read_pressure(self):
        ''' Sample, read pressure registers, and convert to inhg ''' 
        press_inhg = 0
        address = 0x5d
        press_xl = bus.read_byte_data(address,0x28)
        press_l = bus.read_byte_data(address,0x29)
        press_h= bus.read_byte_data(address,0x2a)
        print("Pressure Bytes 0x%02x 0x%02x 0x%02x"%(press_h,press_l,press_xl))
        press_bar = np.int32((press_h<<16) | (press_l<<8) | press_xl)
        press_inhg = (press_bar/4096)/33.864
        return(press_inhg)
        bus.close()
    def enable_sensor(self):
        address = 0x5d
        ctrl_reg1 = bus.read_byte_data(address,0x20)
        bus.write_byte_data(address,0x20,0x80|ctrl_reg1) 
        

    def disable_sensor(self):
        address = 0x5d 
        return 0    
    def close(self):
        ''' Disable the sensor and close connection to i2c port '''
        self.disable_sensor()
        self.bus.close()
       
if  __name__ == "__main__":
    bus = smbus.SMBus(1)
    sensor = lps331(1)
    sensor.find_sensor()
    print(sensor.find_sensor())
    sensor.sample_once()
    print("Temperature = %0.2f Deg C "%(sensor.read_temperature()))
    print("Pressure = %0.2f inHg"%(sensor.read_pressure()))
    sensor.close()
