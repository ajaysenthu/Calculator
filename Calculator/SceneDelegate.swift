//
//  SceneDelegate.swift
//  Calculator
//
//  Created by Ajay S on 14/12/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {

        guard let windowScene = scene as? UIWindowScene else {
            return
        }

        let window = UIWindow(windowScene: windowScene)

        let calculatorVC = CalculatorViewController()

        window.rootViewController = calculatorVC
        window.makeKeyAndVisible()

        self.window = window
    }
}

