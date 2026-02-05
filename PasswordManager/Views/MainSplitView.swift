//
//  MainSplitView.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import SwiftUI

struct MainSplitView: View {
    @StateObject private var listVM = PasswordListViewModel()
    
    var body: some View {
        NavigationView {
            SidebarView()
            DetailsView()
        }
        .environmentObject(listVM)
    }
}

#Preview {
    MainSplitView()
}
