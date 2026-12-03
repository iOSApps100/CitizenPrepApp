//
//  MainTabView.swift
//  CitizenPrepApp
//
//  Created by Vikram Kumar on 03/12/26.
//

import SwiftUI

enum AppTab: Hashable {
    case home
    case words
    case tests
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .tests
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ChapterListView()
                .tabItem { Label("Home", systemImage: "house.fill")}
                .tag(AppTab.home)
            
            NavigationStack {
                PlaceholderView(systemImage: "magnifyingglass", message: "Word meanings will appear here soon")
                    .navigationTitle("Words")
            }
            .tabItem { Label("Words", systemImage: "magnifyingglass")}
            .tag(AppTab.words)
            
            NavigationStack {
                PlaceholderView(systemImage: "timer", message: "Mock tests will appear here.")
                    .navigationTitle("Tests")
            }
            .tabItem { Label("Tests", systemImage: "timer") }
            .tag(AppTab.tests)
        }
        .tint(AppTheme.red)
    }
}

#Preview {
    MainTabView()
}
