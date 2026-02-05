//
//  LockScreenView.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import SwiftUI

struct LockScreenView: View {
    @EnvironmentObject var appVM: AppViewModel
    @State private var masterPassword = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Password Manager")
                .font(.largeTitle)
                .padding()
            
            SecureField("Enter Master Password", text: $masterPassword)
                .frame(width: 240)
            
            Button("Unlock") {
                appVM.unlock()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    LockScreenView()
}
