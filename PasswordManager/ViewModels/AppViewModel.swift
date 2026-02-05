//
//  AppViewModel.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import LocalAuthentication
internal import Combine

final class AppViewModel: ObservableObject {
    @Published var isUnlocked = false
    private var autoLockTimer: Timer?
    private var timeout: TimeInterval = 120
    
    func unlock() {
        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: "Unlock Password Manager") { success, _ in
                DispatchQueue.main.async {
                    self.isUnlocked = success
                    if success {
                        self.startAutoLockTimer()
                    }
                }
            }
        } else {
            self.isUnlocked = true // fallback handled in UI.
        }
    }
    
    func lock() {
        isUnlocked = false
        autoLockTimer?.invalidate()
    }
    
    func startAutoLockTimer() {
        autoLockTimer?.invalidate()
        autoLockTimer = Timer.scheduledTimer(withTimeInterval: timeout, repeats: false) { _ in
            DispatchQueue.main.async {
                self.lock()
            }
        }
    }
}
