//
//  DetailsView.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import SwiftUI

struct DetailsView: View {
    @EnvironmentObject var vm: PasswordListViewModel
    @State private var password = ""
    @State private var reveal = false
    
    var body: some View {
        VStack {
            if let entry = vm.selectedEntry {
                Form {
                    TextField("Website", text: .constant(entry.siteName))
                    TextField("URL", text: .constant(entry.url))
                    TextField("Username", text: .constant(entry.username))
                    
                    HStack {
                        if reveal {
                            Text(password)
                        } else {
                            SecureField("Password", text: .constant(password))
                        }
                        Button {
                            reveal.toggle()
                        } label: {
                            Image(systemName: reveal ? "eye.slash" : "eye")
                        }
                    }
                }
                .onAppear {
                    password = (try? KeychainService.loadPassword(for: entry.keychainKey)) ?? ""
                }
            } else {
                Text("Select an entry")
            }
        }
        .toolbar {
            ToolbarItemGroup {
                Button(action: importCSV) {
                    Label("Import CSV", systemImage: "tray.and.arrow.down")
                }
            }
        }
    }
    
    func importCSV() {
        let panel = NSOpenPanel()
        panel.allowedFileTypes = ["csv"]
        if panel.runModal() == .OK, let url = panel.url {
            vm.importCSV(url: url)
        }
    }
}

#Preview {
    DetailsView()
}
