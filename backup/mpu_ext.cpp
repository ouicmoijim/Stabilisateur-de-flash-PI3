#include <Arduino.h>
#include <Wire.h>
#include "mpu_ext.h"

void mpu_init(void)
{
  Wire.begin(21, 22);               // SDA, SCL
  Wire.beginTransmission(0x68);
  Wire.write(0x6B);                 // PWR_MGMT_1
  Wire.write(0);                    // réveille le capteur
  Wire.endTransmission(true);
}

void mpu_read(short *ay, short *az)
{
  Wire.beginTransmission(0x68);
  Wire.write(0x3D);                 // ACCEL_YOUT_H
  Wire.endTransmission(false);
  Wire.requestFrom(0x68, 4, true);

  int ayH = Wire.read();
  int ayL = Wire.read();
  int azH = Wire.read();
  int azL = Wire.read();

  *ay = (short)((ayH << 8) | ayL);
  *az = (short)((azH << 8) | azL);
}