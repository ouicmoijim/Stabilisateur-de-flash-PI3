const int PIN = 13;

void setup() {
  ledcAttach(PIN, 50, 16);   // 50 Hz, résolution 16 bits
}

void setServo(int us) {
  ledcWrite(PIN, (uint32_t)(us * 65535UL / 20000UL));
}

void loop() {
  setServo(1500); delay(1500);   // centre
  setServo(1000); delay(1500);
  setServo(2000); delay(1500);
}