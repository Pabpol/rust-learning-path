# Semanas 40-47: Proyecto Principal Animatrónico

**Duración:** 48 horas
**Hardware:** Raspberry Pi 4, Dynamixel servos, cámara, estructura completa

---

## Proyecto: Sistema de Control Animatrónico Humanoide Simplificado

**Descripción:** Cabeza/torso animatrónico con 6+ DOF, control en tiempo real

**Especificaciones:**
- 6-8 servos (cabeza: pan/tilt, cejas, mandíbula, etc.)
- Control preciso < 1ms jitter
- Feedback loop con sensores
- Modos: Manual, Scripted, Reactive
- Logging y telemetría

---

## Estado General
- [ ] Semanas 40-41 - Arquitectura y Setup
- [ ] Semanas 42-43 - Core Control System
- [ ] Semanas 44-45 - Comunicación y Scripting
- [ ] Semanas 46-47 - Sensores y Modo Reactivo

**Progreso:** 0/48 horas (0%)

---

## Semanas 40-41: Arquitectura y Setup (12h)

### Semana 40: Diseño (6h)
- [ ] Diseñar arquitectura del sistema
  - Diagrama de componentes
  - Protocolo de comunicación interno
  - State machine para comportamientos
- [ ] Setup Raspberry Pi 4
  - Raspberry Pi OS Lite (64-bit)
  - Rust toolchain
  - Python 3.10+
  - Configurar I2C, SPI, UART

### Semana 41: Hardware Setup (6h)
- [ ] Conectar hardware inicial
  - Servos con PCA9685
  - Test básico de cada servo
  - CAN bus con MCP2515 (opcional)
  - Verificar con osciloscopio
- [ ] Crear estructura de proyecto
  - Workspace: `controller` (Rust), `animation` (Python)
  - Git repo con branches
  - CI/CD inicial

---

## Semanas 42-43: Core Control System (12h)

### Semana 42: Servo Controller (6h)
- [ ] Implementar servo controller en Rust
  - Driver para PCA9685 via I2C
  - Abstracción: `Servo::set_angle()`
  - Smoothing de movimientos (interpolación)
  - Safety limits
- [ ] Tests unitarios

### Semana 43: Behavior Engine (6h)
- [ ] State machine
  - Estados: Idle, Active, Emergency Stop
  - Transiciones
- [ ] Event loop con tokio
- [ ] Prioridad de comandos
- [ ] Logging con tracing

---

## Semanas 44-45: Comunicación y Scripting (12h)

### Semana 44: Interfaz Python-Rust (6h)
- [ ] PyO3 para bindings Rust
  - O usar IPC: sockets, shared memory
- [ ] API simple:
  - `move_servo(id, angle)`
  - `play_sequence(json_file)`
  - `emergency_stop()`

### Semana 45: Sistema de Animación (6h)
- [ ] Formato JSON para secuencias
- [ ] Keyframe interpolation
- [ ] Timeline player en Python
- [ ] Editor simple (CLI o GUI básica)
- [ ] Ejemplos de animaciones

---

## Semanas 46-47: Sensores y Modo Reactivo (12h)

### Semana 46: Integración de Sensores (6h)
- [ ] Cámara Pi: detección de rostros (OpenCV)
- [ ] IMU: orientación de la cabeza
- [ ] INA219: monitorear corriente de servos
- [ ] Sensor data pipeline (async en Rust)

### Semana 47: Comportamiento Reactivo (6h)
- [ ] Tracking de rostros con cámara
- [ ] Movimiento de cabeza para seguir
- [ ] Reacciones a movimiento rápido (IMU)
- [ ] Emergency stop
  - Detectar overcurrent
  - Límites de temperatura
  - Killswitch físico

---

## Checklist del Proyecto

### Hardware
- [ ] Todos los servos funcionando
- [ ] Sensores integrados
- [ ] Cámara operativa
- [ ] Power management estable
- [ ] Estructura mecánica ensamblada

### Software - Rust
- [ ] Servo controller
- [ ] State machine
- [ ] Async event loop
- [ ] Safety systems
- [ ] Logging/telemetry
- [ ] Tests (unit + integration)

### Software - Python
- [ ] Bindings a Rust
- [ ] Animation system
- [ ] Keyframe editor
- [ ] Vision processing
- [ ] Monitoring dashboard

### Integración
- [ ] Python <-> Rust funcionando
- [ ] Secuencias de animación
- [ ] Modo reactivo (cámara)
- [ ] Emergency stop testeado

---

## Retrospectiva Proyecto Principal

**Logros:**
-

**Desafíos técnicos:**
-

**Aprendizajes clave:**
-

**Próximos pasos (Semanas 48-49):**
- Testing comprehensivo
- CI/CD
- Optimización

**Horas:** 0/48
