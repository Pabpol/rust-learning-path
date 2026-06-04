import Flutter
import UIKit

/// MethodChannel handler para alarmas en iOS.
/// Delega en AlarmKitManager (requiere iOS 26+).
class AlarmPlugin: NSObject, FlutterPlugin {

    static func register(with registry: FlutterPluginRegistry) {
        let channel = FlutterMethodChannel(
            name: "com.memorise/alarm",
            binaryMessenger: registry.registrar(forPlugin: "AlarmPlugin").messenger()
        )
        let instance = AlarmPlugin()
        channel.setMethodCallHandler(instance.handle(_:result:))
    }

    func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard let args = call.arguments as? [String: Any] else {
            result(FlutterError(code: "ARGS", message: "Argumentos inválidos", details: nil))
            return
        }

        switch call.method {
        case "scheduleAlarm":
            guard
                let id = args["id"] as? Int,
                let triggerAtMillis = args["triggerAtMillis"] as? Int64
            else {
                result(FlutterError(code: "ARGS", message: "id y triggerAtMillis requeridos", details: nil))
                return
            }
            let triggerDate = Date(timeIntervalSince1970: Double(triggerAtMillis) / 1000.0)
            Task {
                do {
                    try await AlarmKitManager.shared.scheduleAlarm(id: id, triggerAt: triggerDate)
                    result(nil)
                } catch {
                    result(FlutterError(code: "ALARM_ERROR", message: error.localizedDescription, details: nil))
                }
            }

        case "cancelAlarm":
            guard let id = args["id"] as? Int else {
                result(FlutterError(code: "ARGS", message: "id requerido", details: nil))
                return
            }
            Task {
                await AlarmKitManager.shared.cancelAlarm(id: id)
                result(nil)
            }

        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
