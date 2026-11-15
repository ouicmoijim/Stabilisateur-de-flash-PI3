#ifndef MPU_EXT_H
#define MPU_EXT_H
#ifdef __cplusplus
extern "C" {
#endif
void mpu_init(void);
void mpu_read(short *ay, short *az);
#ifdef __cplusplus
}
#endif
#endif