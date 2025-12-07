//
//  SceneDelegate.swift
//  ChuckNorrisFacts
//
//  Created by Toha Shilin on 30.11.25.
//

import UIKit
import RealmSwift

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    var mainCoordinator: MainCoordinator?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        let encryptionKey = getEncryptionKey()
        let config = Realm.Configuration(
            encryptionKey: encryptionKey,
            schemaVersion: 2,
            migrationBlock: { migration, oldSchemaVersion in
                if oldSchemaVersion < 2 { }
            }
        )
        Realm.Configuration.defaultConfiguration = config
        let realm = try! Realm()
        
        
        guard let scene = (scene as? UIWindowScene) else { return }
        let window = UIWindow(windowScene: scene)
        let navigationController = UINavigationController()
        mainCoordinator = MainCoordinator(navigationController: navigationController)
        mainCoordinator?.start()
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
        self.window = window
    }

    func sceneDidDisconnect(_ scene: UIScene) {
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
    }

    func sceneWillResignActive(_ scene: UIScene) {
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
    }
    
    func getEncryptionKey() -> Data {
        let keychainKey = "realm_encryption_key"

        // Проверяем, есть ли ключ в Keychain
        if let existingKey = KeychainHelper.load(key: keychainKey) {
            return existingKey
        }

        // Генерируем новый ключ
        var key = Data(count: 64)
        key.withUnsafeMutableBytes { pointer in
            _ = SecRandomCopyBytes(kSecRandomDefault, 64, pointer.baseAddress!)
        }

        // Сохраняем в Keychain
        KeychainHelper.save(key: keychainKey, data: key)

        return key
    }
}

