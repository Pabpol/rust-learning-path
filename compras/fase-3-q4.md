# Compras Fase 3 - Q4: Proyecto Final Animatrónico

**Presupuesto:** $400
**Comprar en:** Semana 39-40
**Objetivo:** Hardware para proyecto animatrónico completo tipo Weta Workshop

---

## Lista de Compra

### Computación Principal ($100)

| Item | Cant. | Precio | Total |
|------|-------|--------|-------|
| Raspberry Pi 4 (4GB o 8GB) | 1 | $55-75 | $65 |
| MicroSD rápida 64GB | 1 | $15 | $15 |
| Case + ventilador | 1 | $10 | $10 |
| Fuente oficial RPi (USB-C) | 1 | $10 | $10 |

**Subtotal:** $100

---

### Servos de Calidad ($150)

| Item | Cant. | Precio | Total |
|------|-------|--------|-------|
| Dynamixel AX-12A servos digitales | 2 | $50 | $100 |
| Servos MG996R adicionales | 6 | $7 | $42 |
| Micro servos SG90 | 4 | $3 | $12 |

**Subtotal:** $154

**Notas Dynamixel:**
- Feedback de posición, temperatura, carga
- Protocolo serial TTL, chainable
- Usados en robótica profesional
- Alternativa económica: Más MG996R ($7 cada uno)

---

### Estructura Mecánica ($80)

| Item | Cant. | Precio | Total |
|------|-------|--------|-------|
| Kit brazo robótico 6-DOF | 1 | $60 | $60 |
| Accesorios (tornillos, spacers, bearings) | 1 set | $20 | $20 |

**Subtotal:** $80

**Alternativa:** Diseñar e imprimir en 3D si tienes acceso a impresora

---

### Sensores Adicionales ($40)

| Item | Cant. | Precio | Total |
|------|-------|--------|-------|
| Cámara Raspberry Pi Camera Module v2 | 1 | $25 | $25 |
| Sensor de corriente INA219 | 2 | $5 | $10 |
| Force-sensitive resistors (FSR) | 4 | $1.25 | $5 |

**Subtotal:** $40

---

### Power Management ($30)

| Item | Cant. | Precio | Total |
|------|-------|--------|-------|
| Fuente 5V/15A de calidad | 1 | $30 | $30 |

**Subtotal:** $30

---

## Total: $404 (~$400)

---

## Checklist de Compra

### Computación
- [ ] Raspberry Pi 4 (4GB o 8GB)
- [ ] MicroSD 64GB
- [ ] Case con ventilador
- [ ] Fuente oficial RPi

### Servos
- [ ] Dynamixel AX-12A × 2 (o alternativa)
- [ ] MG996R × 6
- [ ] SG90 × 4

### Mecánica
- [ ] Kit brazo 6-DOF
- [ ] Tornillos, spacers, bearings

### Sensores
- [ ] RPi Camera v2
- [ ] INA219 × 2
- [ ] FSR × 4

### Power
- [ ] Fuente 5V/15A

---

## Configuración del Proyecto

### Raspberry Pi 4 Setup
- [ ] Instalar Raspberry Pi OS Lite (64-bit)
- [ ] Configurar SSH
- [ ] Instalar Rust: `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`
- [ ] Instalar Python 3.10+
- [ ] Habilitar I2C, SPI, UART: `sudo raspi-config`
- [ ] Configurar cámara

### Hardware Assembly
- [ ] Montar estructura mecánica
- [ ] Instalar servos
- [ ] Conectar PCA9685 (de Fase 2)
- [ ] Conectar sensores
- [ ] Ruteo de cables
- [ ] Fuente de alimentación

---

## Uso en Proyecto

**Semanas 40-41:** Setup RPi, conectar hardware
**Semanas 42-43:** Core control system
**Semanas 44-45:** Sistema de animación
**Semanas 46-47:** Sensores, cámara, modo reactivo

---

**Fecha de compra:** -
**Total gastado:** $0 / $400
