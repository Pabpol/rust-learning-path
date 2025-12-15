# Semanas 1-4: Rust Básico

**Duración:** 24 horas (6h × 4 semanas)
**Objetivo:** Fundamentos de Rust - Ownership, Types, Traits, Error Handling

---

## Estado General
- [ ] Semana 1 completada
- [ ] Semana 2 completada
- [ ] Semana 3 completada
- [ ] Semana 4 completada

**Progreso:** 0/24 horas (0%)

---

# Semana 1: Setup + Conceptos Básicos

**Fecha inicio:** -
**Fecha fin:** -

## Objetivos
- [ ] Instalar y configurar Rust
- [ ] Variables, tipos, funciones
- [ ] Ownership básico
- [ ] Proyecto: CLI que imprime info del sistema

## Tareas

### Setup (2h)
- [ ] Instalar Rust: `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`
- [ ] Verificar instalación: `rustc --version`, `cargo --version`
- [ ] Instalar VS Code
- [ ] Instalar extensión rust-analyzer
- [ ] Configurar formateo automático (rustfmt)
- [ ] Instalar Clippy: `rustup component add clippy`

### Estudio (3h)
- [ ] Rust Book - Capítulo 1: Getting Started
  - Instalación
  - Hello, World!
  - Hello, Cargo!
- [ ] Rust Book - Capítulo 2: Guessing Game
  - Variables y mutabilidad
  - Input/output
  - Match expressions
- [ ] Rust Book - Capítulo 3: Common Concepts
  - Variables y mutabilidad
  - Data types
  - Functions
  - Control flow

### Práctica (1h)
- [ ] Rustlings: intro, variables, functions
  - Completar todos los ejercicios de estas secciones
  - Experimentar modificando el código

## Proyecto: Hello Cargo (1h)

**Descripción:** CLI que imprime información del sistema operativo

**Repo:** [crear repo en GitHub]

### Requisitos
- [ ] Crear proyecto con `cargo new hello_cargo`
- [ ] Imprimir nombre del OS
- [ ] Imprimir arquitectura
- [ ] Imprimir nombre de usuario
- [ ] Usar `std::env` para obtener info
- [ ] Formatear output de manera legible

### Checklist
- [ ] Código compilado sin warnings
- [ ] Ejecutar `cargo clippy` - sin errores
- [ ] Ejecutar `cargo fmt`
- [ ] README.md con instrucciones
- [ ] Subido a GitHub

**Status:** ⚪ No iniciado

---

## Recursos Estudiados

### The Rust Book
- [Capítulo 1](https://doc.rust-lang.org/book/ch01-00-getting-started.html) - ⭐⭐⭐⭐⭐
  - Notas: Muy claro, buena introducción a Cargo
- [Capítulo 2](https://doc.rust-lang.org/book/ch02-00-guessing-game-tutorial.html) - ⭐⭐⭐⭐⭐
  - Notas: Proyecto práctico, introduce varios conceptos
- [Capítulo 3](https://doc.rust-lang.org/book/ch03-00-common-programming-concepts.html) - ⭐⭐⭐⭐⭐
  - Notas:

### Rustlings
- [Repositorio](https://github.com/rust-lang/rustlings) - ⭐⭐⭐⭐⭐
  - Notas:

---

## Tiempo Real
- **Planeado:** 6h
- **Real:** 0h
- **Diferencia:** 0h

---

## Aprendizajes Clave

### Conceptos Importantes
- **Ownership:**
- **Borrowing:**
- **Cargo:**

### Errores Comunes Encontrados
1.
2.

### Tips y Trucos
-

---

## Notas Personales

### Desafíos
-

### Logros
-

### Para la próxima semana
-

---

# Semana 2: Ownership y Borrowing

**Fecha inicio:** -
**Fecha fin:** -

## Objetivos
- [ ] Entender ownership profundamente
- [ ] Borrowing y referencias
- [ ] Structs básicos
- [ ] Proyecto: Calculadora CLI

## Tareas

### Estudio (3h)
- [ ] Rust Book - Capítulo 4: Ownership
  - What is Ownership?
  - References and Borrowing
  - The Slice Type
- [ ] Rust Book - Capítulo 5: Structs
  - Defining and Instantiating Structs
  - Method Syntax
- [ ] Rustlings: ownership, move_semantics, structs

### Práctica (2h)
- [ ] Experimentar con ownership
  - Crear ejemplos de move
  - Ejemplos de borrow
  - Ejemplos de mutable borrow
- [ ] Completar todos los ejercicios de Rustlings en estas secciones

## Proyecto: Calculadora CLI (1h)

**Descripción:** Calculadora de línea de comandos con operaciones básicas

**Repo:** [crear repo en GitHub]

### Requisitos
- [ ] Leer argumentos: `cargo run -- 5 + 3`
- [ ] Operaciones: +, -, *, /
- [ ] Error handling para división por cero
- [ ] Error handling para argumentos inválidos
- [ ] Match patterns para operaciones
- [ ] Tests básicos

### Checklist
- [ ] Compilado sin warnings
- [ ] `cargo clippy` sin errores
- [ ] `cargo test` pasa
- [ ] README.md
- [ ] Subido a GitHub

**Status:** ⚪ No iniciado

---

## Recursos Estudiados

### The Rust Book
- [Capítulo 4](https://doc.rust-lang.org/book/ch04-00-understanding-ownership.html) - Rating: ⭐⭐⭐⭐⭐
  - Notas:
- [Capítulo 5](https://doc.rust-lang.org/book/ch05-00-structs.html) - Rating: ⭐⭐⭐⭐⭐
  - Notas:

### Otros
- [Rust by Example - Ownership](https://doc.rust-lang.org/rust-by-example/scope.html)
  - Notas:

---

## Tiempo Real
- **Planeado:** 6h
- **Real:** 0h
- **Diferencia:** 0h

---

## Aprendizajes Clave

### Ownership Rules
1. Each value in Rust has a variable that's called its owner
2. There can only be one owner at a time
3. When the owner goes out of scope, the value will be dropped

### Borrowing Rules
1.
2.

---

## Notas Personales

-

---

# Semana 3: Enums, Pattern Matching, Error Handling

**Fecha inicio:** -
**Fecha fin:** -

## Objetivos
- [ ] Enums y pattern matching
- [ ] Option<T> y Result<T, E>
- [ ] Error handling robusto
- [ ] Proyecto: File reader con error handling

## Tareas

### Estudio (3h)
- [ ] Rust Book - Capítulo 6: Enums and Pattern Matching
  - Defining an Enum
  - The match Control Flow Construct
  - Concise Control Flow with if let
- [ ] Rust Book - Capítulo 9: Error Handling
  - Unrecoverable Errors with panic!
  - Recoverable Errors with Result
  - To panic! or Not to panic!
- [ ] Rustlings: enums, error_handling

### Práctica (2h)
- [ ] Experimentar con Option<T>
- [ ] Experimentar con Result<T, E>
- [ ] Usar `?` operator
- [ ] Custom error types

## Proyecto: File Reader con Error Handling (1h)

**Descripción:** Programa que lee un archivo y parsea su contenido con manejo robusto de errores

**Repo:** [crear repo en GitHub]

### Requisitos
- [ ] Leer archivo desde path en argumentos
- [ ] Parsear contenido (ej: CSV o JSON simple)
- [ ] Manejar errores:
  - Archivo no existe
  - Sin permisos
  - Contenido inválido
- [ ] Usar `?` operator
- [ ] Mensajes de error claros
- [ ] Tests para casos de error

### Checklist
- [ ] Compilado sin warnings
- [ ] `cargo clippy` sin errores
- [ ] `cargo test` pasa (incluir tests de error)
- [ ] Documentación
- [ ] Subido a GitHub

**Status:** ⚪ No iniciado

---

## Recursos Estudiados

### The Rust Book
- [Capítulo 6](https://doc.rust-lang.org/book/ch06-00-enums.html) - Rating: ⭐⭐⭐⭐⭐
  - Notas:
- [Capítulo 9](https://doc.rust-lang.org/book/ch09-00-error-handling.html) - Rating: ⭐⭐⭐⭐⭐
  - Notas:

---

## Tiempo Real
- **Planeado:** 6h
- **Real:** 0h
- **Diferencia:** 0h

---

## Aprendizajes Clave

### Option<T> vs Result<T, E>
- Option:
- Result:

### Error Handling Strategies
-

---

## Notas Personales

-

---

# Semana 4: Generics, Traits, Lifetimes

**Fecha inicio:** -
**Fecha fin:** -

## Objetivos
- [ ] Entender generics
- [ ] Traits y trait bounds
- [ ] Lifetimes básicos
- [ ] Proyecto: CLI JSON parser

## Tareas

### Estudio (3h)
- [ ] Rust Book - Capítulo 10: Generic Types, Traits, and Lifetimes
  - Generic Data Types
  - Traits: Defining Shared Behavior
  - Validating References with Lifetimes
- [ ] Rustlings: generics, traits, lifetimes
- [ ] Documentación de serde

### Práctica (2h)
- [ ] Crear funciones genéricas
- [ ] Implementar traits (Debug, Display)
- [ ] Experimentar con lifetimes
- [ ] Usar serde para JSON

## Proyecto: CLI JSON Parser (1h)

**Descripción:** Parser de JSON que deserializa a structs Rust

**Repo:** [crear repo en GitHub]

### Requisitos
- [ ] Usar `serde` y `serde_json`
- [ ] Definir structs para datos
- [ ] Implementar traits Debug, Display
- [ ] Leer JSON desde archivo
- [ ] Imprimir datos parseados
- [ ] Manejo genérico con `Result<T, E>`
- [ ] Tests para parsing válido e inválido

### Checklist
- [ ] Compilado sin warnings
- [ ] `cargo clippy` sin errores
- [ ] `cargo test` pasa
- [ ] Documentación con ejemplos (`cargo doc`)
- [ ] Subido a GitHub

**Status:** ⚪ No iniciado

---

## Recursos Estudiados

### The Rust Book
- [Capítulo 10](https://doc.rust-lang.org/book/ch10-00-generics.html) - Rating: ⭐⭐⭐⭐⭐
  - Notas:

### Serde
- [Serde Documentation](https://serde.rs/) - Rating:
  - Notas:

---

## Tiempo Real
- **Planeado:** 6h
- **Real:** 0h
- **Diferencia:** 0h

---

## Aprendizajes Clave

### Generics
-

### Traits
-

### Lifetimes
-

---

## Notas Personales

-

---

# Retrospectiva Semanas 1-4

## ¿Qué funcionó bien?

-

## ¿Qué fue difícil?

-

## Conceptos que necesitan más práctica

1.
2.
3.

## Ajustes para las próximas semanas

-

## Proyectos completados

- [ ] Hello Cargo
- [ ] Calculadora CLI
- [ ] File reader
- [ ] JSON parser

## Logros destacados

-

---

**Progreso total semanas 1-4:** 0/24 horas
