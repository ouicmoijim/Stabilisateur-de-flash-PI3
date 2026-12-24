/* Copyright 2023 The MathWorks, Inc. */
#ifndef EXAMPLE_H
#define EXAMPLE_H
#include "rtwtypes.h"
#ifdef __cplusplus
extern "C" {
    #endif
    void stepFunctionLecteurV1(double * angle_X,int size_vector_1,double SDA,int size_vector_a,double SCL,int size_vector_b);
    void setupFunctionLecteurV1();
    #ifdef __cplusplus
}
#endif
#endif