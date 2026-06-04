import Foundation

// AlarmKit es exclusivo de iOS 26+. El proyecto no soporta versiones anteriores.
// El guard @available se mantiene para que el código compile en Xcode con SDK < 26;
// en runtime en iOS < 26 simplemente lanzará el error UNSUPPORTED.
@available(iOS 26.0, *)
import AlarmKit

/// Singleton que envuelve AlarmKit.AlarmScheduler.
/// En iOS < 26 todos los métodos lanzan AlarmKitError.unsupported.
actor AlarmKitManager {
    static let shared = AlarmKitManager()
    private init() {}

    func scheduleAlarm(id: Int, triggerAt: Date) async throws {
        guard #available(iOS 26.0, *) else {
            throw AlarmKitError.unsupported
        }
        let alarmId = AlarmID(rawValue: "\(id)")
        let trigger = AlarmTrigger.date(triggerAt)
        // Configuración mínima para el PoC del Sprint 0.
        // Sprint 3 añadirá el AlarmPresentation con la pantalla de candado.
        let alarm = Alarm(
            id: alarmId,
            trigger: trigger,
            schedule: .once,
            presentation: AlarmPresentation(
                title: "MemoRise",
                body: "Hora de repasar tu día"
            )
        )
        try await AlarmScheduler.shared.schedule(alarm)
    }

    func cancelAlarm(id: Int) async {
        guard #available(iOS 26.0, *) else { return }
        let alarmId = AlarmID(rawValue: "\(id)")
        await AlarmScheduler.shared.cancel(alarmId)
    }
}

enum AlarmKitError: LocalizedError {
    case unsupported

    var errorDescription: String? {
        switch self {
        case .unsupported:
            return "AlarmKit requiere iOS 26 o superior."
        }
    }
}
