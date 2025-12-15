# Semanas 18-22: Rust Embedded

**Duración:** 30 horas
**Hardware:** Raspberry Pi Pico, ESP32, STM32, servos, sensores

---

## Estado General
- [ ] Semana 18 - Embedded Setup + Blink LED
- [ ] Semana 19 - GPIO y Control de Servos
- [ ] Semana 20 - I2C y Sensores (MPU6050)
- [ ] Semana 21 - UART y Comunicación Serial
- [ ] Semana 22 - Proyecto Integrador: Brazo 2-DOF

**Progreso:** 0/30 horas (0%)

---

## Semana 18: Embedded Rust Setup + Blink (6h)

### Objetivos
- [ ] Instalar herramientas: probe-rs, flip-link
- [ ] Entender `no_std`
- [ ] Proyecto: Blink LED en Raspberry Pi Pico

### Recursos
- Embedded Rust Book
- Pico Rust Examples (rp-hal)

### Proyecto: Blink LED
- [ ] Setup toolchain para ARM Cortex-M
- [ ] Flash firmware al Pico
- [ ] GPIO básico
- [ ] Diferentes patrones de blink

**Hardware necesario:**
- Raspberry Pi Pico
- Breadboard
- LED + resistencia 220Ω
- Cable USB

---

## Semana 19: GPIO y Control de Servos (6h)

### Objetivos
- [ ] PWM (Pulse Width Modulation)
- [ ] Controlar servos con duty cycle
- [ ] Timing preciso

### Proyecto: Control de 2 servos
- [ ] Configurar PWM en Pico
- [ ] Sweep patterns (0° a 180°)
- [ ] Control preciso de ángulos
- [ ] Movimientos suaves

**Hardware necesario:**
- Pico
- 2× Servos MG996R
- Fuente externa 5V (o USB)
- Breadboard

---

## Semana 20: I2C y Sensores (6h)

### Objetivos
- [ ] Protocolo I2C
- [ ] Leer MPU6050 (acelerómetro/giroscopio)
- [ ] Debugging con osciloscopio lógico

### Recursos
- embedded-hal Documentation
- MPU6050 datasheet

### Proyecto: IMU data logger
- [ ] Configurar I2C
- [ ] Leer datos del sensor
- [ ] Output vía UART
- [ ] Verificar señales con osciloscopio

**Hardware necesario:**
- Pico
- MPU6050
- Osciloscopio lógico USB
- Cables

---

## Semana 21: UART y Comunicación Serial (6h)

### Objetivos
- [ ] Configurar UART
- [ ] Enviar/recibir datos
- [ ] Integración Python <-> Rust embedded

### Proyecto: Servo control vía comandos serial
- [ ] Python script envía comandos
- [ ] Pico controla servos
- [ ] Feedback vía serial
- [ ] Protocolo simple de comandos

**Hardware necesario:**
- Pico
- Servos
- USB serial

---

## Semana 22: Proyecto Integrador Embedded (6h)

### Proyecto: Brazo robótico 2-DOF controlado por IMU

**Descripción:** Sistema donde un IMU controla 2 servos que replican su orientación

**Requisitos:**
- [ ] MPU6050 lee orientación (pitch/roll)
- [ ] 2 servos replican movimiento en tiempo real
- [ ] Visualización en Python (matplotlib)
- [ ] Embedded Rust + Python integration
- [ ] Lag < 50ms

**Hardware necesario:**
- Pico
- MPU6050
- 2× Servos MG996R
- Estructura simple (puede ser cartón)

---

## Retrospectiva Semanas 18-22

### Proyectos completados
- [ ] Blink LED
- [ ] Control de servos
- [ ] IMU logger
- [ ] Servo serial control
- [ ] Brazo 2-DOF

### Habilidades embedded adquiridas
- [ ] `no_std` Rust
- [ ] GPIO, PWM
- [ ] I2C
- [ ] UART
- [ ] Debugging con osciloscopio

**Horas:** 0/30
