# Semanas 27-31: Protocolos CAN

**Duración:** 30 horas
**Hardware:** MCP2515, PCAN-USB, microcontroladores

---

## Estado General
- [ ] Semana 27 - Fundamentos de CAN
- [ ] Semana 28 - CAN en Linux (SocketCAN)
- [ ] Semana 29 - CAN con Microcontroladores
- [ ] Semana 30 - CANopen Básico
- [ ] Semana 31 - Proyecto Integrador CAN

**Progreso:** 0/30 horas (0%)

---

## Semana 27: Fundamentos de CAN (6h)

### Objetivos
- [ ] Teoría: CAN 2.0A/B, arbitraje, frames
- [ ] CAN vs CANFD
- [ ] Standard vs Extended IDs

### Recursos
- Introduction to CAN (TI PDF)
- CAN Specification (ISO 11898)

### Tareas
- [ ] Estudiar CAN specification
- [ ] Entender bit timing y baudrate
- [ ] Arbitraje y prioridades
- [ ] Error handling en CAN

---

## Semana 28: CAN en Linux (6h)

### Objetivos
- [ ] Setup SocketCAN
- [ ] Usar can-utils
- [ ] CAN sniffer en Rust

### Recursos
- SocketCAN Documentation
- socketcan-rs crate

### Proyecto: CAN sniffer en Rust
- [ ] Leer frames de bus CAN
- [ ] Parsear y display
- [ ] Filtrado de IDs
- [ ] Log a archivo

**Hardware:** PCAN-USB, laptop Linux

---

## Semana 29: CAN con Microcontroladores (6h)

### Objetivos
- [ ] MCP2515 SPI interface
- [ ] Configurar en embedded Rust
- [ ] Two-node network

### Proyecto: Two-node CAN network
- [ ] Pico 1 envía mensajes
- [ ] Pico 2 recibe y responde
- [ ] Python monitor en PC
- [ ] Verificar con osciloscopio

**Hardware:** 2× Pico, 2× MCP2515, cables CAN

---

## Semana 30: CANopen (6h)

### Objetivos
- [ ] Introducción a CANopen
- [ ] Object dictionary, SDO, PDO
- [ ] Servo control via CANopen

### Recursos
- CANopen Introduction

### Proyecto: Servo control via CANopen
- [ ] Implementar subset de CANopen
- [ ] Control de servo con PDOs
- [ ] Heartbeat

---

## Semana 31: Proyecto Integrador CAN (6h)

### Proyecto: Multi-servo CAN network

**Descripción:** Red con 3+ nodos controlando servos sincronizados

**Requisitos:**
- [ ] 3+ nodos con servos
- [ ] Coordinator node
- [ ] Sincronización de movimientos
- [ ] Protocolo custom sobre CAN
- [ ] Emergency stop global

**Hardware:** 3× Pico, 3× MCP2515, 6× servos, PCA9685

---

## Retrospectiva CAN

**Proyectos completados:**
- [ ] CAN sniffer
- [ ] Two-node network
- [ ] Servo CANopen
- [ ] Multi-servo network

**Horas:** 0/30
