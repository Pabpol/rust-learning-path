# Rust Learning Path - Weta Workshop Animatronics

**Objetivo:** Desarrollar habilidades para aplicar como Senior Software Developer - Animatronics en Weta Workshop
**Duración:** 1 año (52 semanas)
**Dedicación:** 6 horas/semana (2h × 3 días)
**Total:** 312 horas
**Presupuesto Hardware:** $1000 USD

---

## Estado del Proyecto

**Fecha de inicio:** [Agregar fecha]
**Semana actual:** 0
**Progreso general:** 0% (0/312 horas completadas)

---

## Mapa del Path

```
Q1: Fundamentos          Q2: Embedded           Q3: Protocolos         Q4: Proyecto Final
───────────────          ────────────           ──────────────         ──────────────────
Semanas 1-13 (78h)       Semanas 14-26 (78h)    Semanas 27-39 (78h)    Semanas 40-52 (78h)
$0 hardware              $250 hardware          $350 hardware          $400 hardware

🦀 Rust Básico           🔧 C/C++ Basics         🔌 CAN Protocol        🤖 Animatronic System
🐍 Python Basics         📟 Embedded Rust        📡 RS485 & Modbus      🎮 Unity/Unreal
⚙️  CI/CD Setup           ⚡ Async Rust           🌐 EtherCAT Intro      📦 Portfolio Complete
                         🔄 Hardware Control     🎯 PID Control
                                                🤖 Kinematics
```

---

## Requisitos de Weta Workshop

### Obligatorios
- ✅ Proficiency en **Rust** (principal)
- ✅ **Python** y **C/C++**
- ✅ **Linux CLI** (ya tengo)
- ✅ **Git** y CI/CD (ya tengo Git)
- ✅ High-level y low-level/embedded environments
- ✅ Protocolos: **CAN/CANFD**, **RS485**, **EtherCAT**

### Ideales
- ✅ Sistemas de control
- ✅ Linux avanzado
- ✅ Unreal o Unity

---

## Plan por Trimestre

### [Q1: Fundamentos Rust + Python](Q1-Fundamentos/) (Semanas 1-13)
**Hardware:** Ninguno ($0)
**Enfoque:** Software development, fundamentos sólidos

| Semanas | Tema | Archivos |
|---------|------|----------|
| 1-4 | Rust Básico (Ownership, Tipos, Traits) | [📝 semanas-1-4.md](Q1-Fundamentos/semanas-1-4.md) |
| 5-8 | Rust Intermedio (Testing, Módulos, Iterators) | [📝 semanas-5-8.md](Q1-Fundamentos/semanas-5-8.md) |
| 9-11 | Python (Fundamentos, NumPy, PySerial) | [📝 semanas-9-11.md](Q1-Fundamentos/semanas-9-11.md) |
| 12-13 | CI/CD y Review | [📝 semanas-12-13.md](Q1-Fundamentos/semanas-12-13.md) |

**Proyectos:** CLI tools, parsers, log analyzer, PID simulator
**Milestone:** 3+ proyectos Rust en GitHub con CI/CD

---

### [Q2: C/C++ + Embedded + Rust Avanzado](Q2-Embedded/) (Semanas 14-26)
**Hardware:** $250 - [Ver lista de compra](compras/fase-1-q2.md)
**Enfoque:** Low-level programming, microcontroladores

| Semanas | Tema | Archivos |
|---------|------|----------|
| 14-17 | C/C++ Fundamentos | [📝 semanas-14-17.md](Q2-Embedded/semanas-14-17.md) |
| 18-22 | Rust Embedded (Pico, ESP32, servos, I2C) | [📝 semanas-18-22.md](Q2-Embedded/semanas-18-22.md) |
| 23-25 | Async Rust (Tokio, concurrency) | [📝 semanas-23-25.md](Q2-Embedded/semanas-23-25.md) |
| 26 | Review Q2 | [📝 semana-26.md](Q2-Embedded/semana-26.md) |

**Hardware clave:** Raspberry Pi Pico, ESP32, STM32, servos, IMU
**Proyectos:** Blink LED, servo control, IMU logger, brazo robótico 2-DOF
**Milestone:** Sistema embedded funcional con sensores y actuadores

---

### [Q3: Protocolos de Comunicación + Control](Q3-Protocolos/) (Semanas 27-39)
**Hardware:** $350 - [Ver lista de compra](compras/fase-2-q3.md)
**Enfoque:** Protocolos industriales, sistemas de control

| Semanas | Tema | Archivos |
|---------|------|----------|
| 27-31 | CAN/CANFD (SocketCAN, CANopen) | [📝 semanas-27-31-can.md](Q3-Protocolos/semanas-27-31-can.md) |
| 32-35 | RS485 y Modbus | [📝 semanas-32-35-rs485.md](Q3-Protocolos/semanas-32-35-rs485.md) |
| 36-37 | EtherCAT (teoría y simulación) | [📝 semanas-36-37-ethercat.md](Q3-Protocolos/semanas-36-37-ethercat.md) |
| 38-39 | Control PID y Cinemática | [📝 semanas-38-39-control.md](Q3-Protocolos/semanas-38-39-control.md) |

**Hardware clave:** MCP2515 CAN, MAX485 RS485, PCAN-USB, steppers, encoders
**Proyectos:** Red CAN multi-nodo, Modbus sensor network, PID motor control
**Milestone:** Dominio de protocolos industriales

---

### [Q4: Proyecto Integrador Animatrónico](Q4-Proyecto-Final/) (Semanas 40-52)
**Hardware:** $400 - [Ver lista de compra](compras/fase-3-q4.md)
**Enfoque:** Proyecto completo tipo Weta Workshop

| Semanas | Tema | Archivos |
|---------|------|----------|
| 40-47 | Sistema Animatrónico (Rust + Python + Hardware) | [📝 semanas-40-47-animatronic.md](Q4-Proyecto-Final/semanas-40-47-animatronic.md) |
| 48-49 | Testing, CI/CD, Optimización | [📝 semanas-48-49-testing.md](Q4-Proyecto-Final/semanas-48-49-testing.md) |
| 50-51 | Unity/Unreal (opcional) | [📝 semanas-50-51-unity.md](Q4-Proyecto-Final/semanas-50-51-unity.md) |
| 52 | Portfolio y Preparación | [📝 semana-52-portfolio.md](Q4-Proyecto-Final/semana-52-portfolio.md) |

**Hardware clave:** Raspberry Pi 4, Dynamixel servos, cámara, estructura mecánica
**Proyecto Principal:** Cabeza/torso animatrónico con 6-8 DOF, control en tiempo real
**Milestone:** Portfolio completo, aplicación a Weta Workshop enviada

---

## Progreso y Tracking

📊 [**Ver progreso detallado**](progreso.md) - Métricas, horas, proyectos completados
📚 [**Recursos de estudio**](recursos.md) - Libros, cursos, links útiles
💰 **Compras de hardware:**
  - [Fase 1 - Q2: $250](compras/fase-1-q2.md)
  - [Fase 2 - Q3: $350](compras/fase-2-q3.md)
  - [Fase 3 - Q4: $400](compras/fase-3-q4.md)

---

## Milestones Principales

- [ ] **M1 (Semana 4):** Primer proyecto Rust en GitHub
- [ ] **M2 (Semana 8):** 3+ proyectos Rust con tests
- [ ] **M3 (Semana 13):** ✅ Q1 completo + CI/CD
- [ ] **M4 (Semana 18):** LED blinking en embedded
- [ ] **M5 (Semana 22):** Proyecto IMU + servos funcional
- [ ] **M6 (Semana 26):** ✅ Q2 completo + portfolio embedded
- [ ] **M7 (Semana 31):** Red CAN multi-nodo operativa
- [ ] **M8 (Semana 35):** Integración CAN + RS485
- [ ] **M9 (Semana 39):** ✅ Q3 completo + todos los protocolos
- [ ] **M10 (Semana 47):** Animatronic funcional
- [ ] **M11 (Semana 49):** Sistema testeado y optimizado
- [ ] **M12 (Semana 52):** 🎯 Portfolio listo + aplicación a Weta

---

## Próximos Pasos (Semana 0)

### Setup Inicial
- [ ] Instalar Rust: `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`
- [ ] Instalar VS Code + extensión rust-analyzer
- [ ] Configurar Git: `git config --global user.name "Tu Nombre"`
- [ ] Crear cuenta GitHub (si no tienes)
- [ ] Marcar fecha de inicio en calendario
- [ ] Crear hábito de estudio (3 días/semana, 2h cada uno)

### Semana 1 - ¡Empezar!
- [ ] Leer Rust Book capítulos 1-3
- [ ] Completar primeros ejercicios de Rustlings
- [ ] Crear primer proyecto: "hello_cargo"
- [ ] Hacer primer commit en GitHub
- [ ] Actualizar [progreso.md](progreso.md)

---

## Recursos Clave

**Rust:**
- [The Rust Book](https://doc.rust-lang.org/book/) (gratis, esencial)
- [Rustlings](https://github.com/rust-lang/rustlings) (ejercicios)
- [Rust by Example](https://doc.rust-lang.org/rust-by-example/)

**Embedded:**
- [Embedded Rust Book](https://docs.rust-embedded.org/book/)
- [Discovery Book](https://docs.rust-embedded.org/discovery/) (STM32)

**Protocolos:**
- [SocketCAN](https://www.kernel.org/doc/html/latest/networking/can.html)
- [Modbus Spec](https://modbus.org/specs.php)

**Comunidades:**
- [r/rust](https://reddit.com/r/rust)
- [Rust Users Forum](https://users.rust-lang.org/)
- [Embedded Rust Matrix](https://matrix.to/#/#rust-embedded:matrix.org)

---

## Notas Importantes

1. **Consistencia > Intensidad:** Mejor 2h × 3 días que 6h de una vez
2. **Proyectos > Tutoriales:** Aprender haciendo cosas reales
3. **Documentar todo:** Cada proyecto es material de portfolio
4. **No saltarse fundamentos:** Ownership en Rust es crucial
5. **Hardware gradual:** Comprar cuando lo necesites (Q1 sin hardware)
6. **Comunidad:** Hacer preguntas, compartir progreso

---

## Plan Completo Detallado

El plan completo con todas las semanas, tareas, y recursos está en:
[**📋 Plan completo (~500 líneas)**](.claude/plans/proud-baking-duckling.md)

---

**Versión:** 1.0
**Última actualización:** 2025-12-15
**Estado:** 🚀 Listo para comenzar

---

> "The journey of a thousand miles begins with one step." - Lao Tzu

¡Éxito en tu camino a Weta Workshop! 🎬🤖🦀
