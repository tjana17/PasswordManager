//
//  SidebarView.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import SwiftUI

struct SidebarView: View {
    @EnvironmentObject var vm: PasswordListViewModel
    @State private var search = ""
    
    var body: some View {
        List(selection: $vm.selectedEntry) {
            ForEach(vm.entries.filter { search.isEmpty || $0.siteName.localizedCaseInsensitiveContains(search) }) { entry in
                Text(entry.siteName).tag(entry)
            }
        }
        .searchable(text: $search)
        .navigationTitle("Passwords")
                            
    }
}

#Preview {
    SidebarView()
}
