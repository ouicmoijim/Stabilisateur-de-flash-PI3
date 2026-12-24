#include "LecteurV1.h"
#include "Arduino.h"
#include <Wire.h>
#include <math.h>

void setupFunctionLecteurV1(){
    Wire1.begin(21, 22);
    Wire1.beginTransmission(0x68);
    Wire1.write(0x6B);
    Wire1.write(0);
    Wire1.endTransmission(true);
}

// angle_X double [1,1]
// SDA double [1,1]
// SCL double [1,1]
void stepFunctionLecteurV1(double * angle_X,int size_vector_1,double SDA,
                           int size_vector_a,double SCL,int size_vector_b){
    Wire1.beginTransmission(0x68);
    Wire1.write(0x3D);
    Wire1.endTransmission(false);
    Wire1.requestFrom(0x68, 4, true);

    int ayH = Wire1.read();
    int ayL = Wire1.read();
    int azH = Wire1.read();
    int azL = Wire1.read();

    short ay = (short)((ayH << 8) | ayL);
    short az = (short)((azH << 8) | azL);

    *angle_X = atan2((double)ay, (double)az) * 180.0 / PI;
}





