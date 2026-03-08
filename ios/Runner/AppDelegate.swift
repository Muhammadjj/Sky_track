import Flutter
import UIKit
import FirebaseMessaging
import GoogleMaps

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

      UNUserNotificationCenter.current().delegate = self
      let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
      UNUserNotificationCenter.current().requestAuthorization(
        options: authOptions,
        completionHandler: { _, _ in }
      )

      application.registerForRemoteNotifications()
      GeneratedPluginRegistrant.register(with: self)

      //! Load .env file API Key
    if let apiKey = ProcessInfo.processInfo.environment["GOOGLE_MAPS_API"] {
        GMSServices.provideAPIKey(apiKey)
    } else {
        print("Google Maps API Key is missing!")
    }

      return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
      //!  ****************************************************
  override func userNotificationCenter(
      _ center: UNUserNotificationCenter,
      willPresent notification: UNNotification,
      withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
      if #available(iOS 14.0, *) {
          completionHandler([[.banner, .badge, .sound]])
      } else {
          completionHandler([.alert, .badge, .sound])
      }
  }
}


import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
