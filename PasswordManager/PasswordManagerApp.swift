//
//  PasswordManagerApp.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import SwiftUI

@main
struct PasswordManagerApp: App {
    @StateObject private var appVM = AppViewModel()
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appVM)
        }
    }
}

// MARK: - RootView.swift
struct RootView: View {
    @EnvironmentObject var appVM: AppViewModel
    
    var body: some View {
        Group {
            if appVM.isUnlocked {
                MainSplitView()
            } else {
                LockScreenView()
            }
        }
        .onAppear { appVM.startAutoLockTimer() }
    }
}
