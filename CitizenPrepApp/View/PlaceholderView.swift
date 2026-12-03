//
//  PlaceholderView.swift
//  CitizenPrepApp
//
//  Created by Vikram Kumar on 03/12/26.
//

import SwiftUI

struct PlaceholderView: View {
    let systemImage: String
    let message: String
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 48))
                .foregroundStyle(.secondary)
            Text("Coming Soon")
                .font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppTheme.screenBackground.ignoresSafeArea())
    }
}

#Preview {
    PlaceholderView(systemImage: "timer", message: "Mock tests will appear soon")
}
