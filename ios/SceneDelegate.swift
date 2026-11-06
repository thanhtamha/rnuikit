//
//  SceneDelegate.swift
//  ttha
//
//  Created by Ha Thanh Tam on 06/11/2026.
//
import UIKit
import React

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
  var window: UIWindow?

  func scene(_ scene: UIScene,
             willConnectTo session: UISceneSession,
             options connectionOptions: UIScene.ConnectionOptions) {
    
    guard let windowScene = scene as? UIWindowScene,
          let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }

    // RCTAppDelegate already built the root VC in didFinishLaunching.
    // Move it into a window that belongs to this scene.
    let oldWindow = appDelegate.window
    let rootVC = oldWindow.rootViewController
    oldWindow.rootViewController = nil
    oldWindow.isHidden = true

    let window = UIWindow(windowScene: windowScene)
    window.rootViewController = rootVC
    window.makeKeyAndVisible()

    self.window = window
    appDelegate.window = window

    // Cold-start deep links
    if let url = connectionOptions.urlContexts.first?.url {
      RCTLinkingManager.application(UIApplication.shared, open: url, options: [:])
    }
    if let activity = connectionOptions.userActivities.first {
      RCTLinkingManager.application(UIApplication.shared, continue: activity, restorationHandler: { _ in })
    }
  }

  // Deep links while running
  func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    guard let url = URLContexts.first?.url else { return }
    RCTLinkingManager.application(UIApplication.shared, open: url, options: [:])
  }

  // Universal links while running
  func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
    RCTLinkingManager.application(UIApplication.shared, continue: userActivity, restorationHandler: { _ in })
  }
}
