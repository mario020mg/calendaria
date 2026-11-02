import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    // Opens Stripe Checkout in Safari for `BillingService`
    // (lib/services/billing_service.dart) without a url_launcher dependency.
    if let controller = window?.rootViewController as? FlutterViewController {
      let channel = FlutterMethodChannel(
        name: "calendaria/browser", binaryMessenger: controller.binaryMessenger)
      channel.setMethodCallHandler { call, result in
        guard call.method == "openUrl" else {
          result(FlutterMethodNotImplemented)
          return
        }
        guard let args = call.arguments as? [String: Any],
          let string = args["url"] as? String,
          let url = URL(string: string)
        else {
          result(false)
          return
        }
        UIApplication.shared.open(url, options: [:]) { ok in result(ok) }
      }

      // App version and device for feedback reports
      // (lib/services/feedback_info.dart) without package_info_plus or
      // device_info_plus.
      let device = FlutterMethodChannel(
        name: "calendaria/device", binaryMessenger: controller.binaryMessenger)
      device.setMethodCallHandler { call, result in
        guard call.method == "info" else {
          result(FlutterMethodNotImplemented)
          return
        }
        let info = Bundle.main.infoDictionary ?? [:]
        // The hardware identifier, e.g. "iPhone15,2".
        var system = utsname()
        uname(&system)
        let model = withUnsafePointer(to: &system.machine) {
          $0.withMemoryRebound(to: CChar.self, capacity: 1) { String(cString: $0) }
        }
        result([
          "version": info["CFBundleShortVersionString"] as? String ?? "",
          "build": info["CFBundleVersion"] as? String ?? "",
          "osVersion": "\(UIDevice.current.systemName) \(UIDevice.current.systemVersion)",
          "manufacturer": "Apple",
          "model": model,
        ])
      }
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
