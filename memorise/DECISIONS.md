# Decisiones técnicas — MemoRise

## Versiones fijadas (Sprint 0)

| Componente | Versión |
|---|---|
| Flutter | 3.44.1 (stable) |
| Dart | 3.12.1 |
| drift | 2.28.2 |
| flutter_riverpod | 2.6.1 |
| riverpod_generator | 2.6.5 |
| sqlite3_flutter_libs | 0.5.42 |

## Drift elegido sobre Isar

- Modelo de datos relacional (Tarea con campos opcionales, Alarma).
- Migraciones tipadas y automáticas via `schemaVersion`.
- SQL portable: facilita eventual sincronización con backend.
- Isar v4 sigue en alpha; mayor riesgo de cambios de API.

## iOS: solo iOS 26+ (AlarmKit)

- El MVP no soporta iOS < 26. No hay fallback.
- AlarmKit requiere entitlement `com.apple.developer.alarm` para App Store.
  Para TestFlight/desarrollo en dispositivo propio no se necesita.
- `AlarmKitManager.swift` usa `#available(iOS 26.0, *)` para que el código
  compile con SDKs más antiguos si es necesario, pero falla en runtime.

## Android: USE_EXACT_ALARM + ForegroundService specialUse

- `USE_EXACT_ALARM` (vs `SCHEDULE_EXACT_ALARM`) no requiere dialogo de usuario;
  es el permiso correcto para apps declaradas como reloj/alarma.
- `foregroundServiceType="specialUse"` requerido en Android 14+.
- `setAlarmClock` garantiza disparo exacto incluso en Doze mode y muestra
  el ícono de reloj en la barra de estado.

## Horas almacenadas como minutos desde medianoche (Int)

- Evita dependencias de timezone en valores intra-día.
- Reconstrucción como `TimeOfDay` en capa de dominio.
- Rango válido: 0–1439.
