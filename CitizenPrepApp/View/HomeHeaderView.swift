import SwiftUI

struct HomeHeaderView: View {
    let isStartEnabled: Bool
    let onStartStudying: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Text("Welcome!")
                .font(.title2.bold())
                .frame(maxWidth: .infinity)
                .overlay(alignment: .trailing) {
                    Image(systemName: "gearshape.fill")
                        .font(.title3)
                }

            Image(systemName: "leaf.fill")
                .font(.system(size: 64))
                .foregroundStyle(.white.opacity(0.35))

            Button(action: onStartStudying) {
                HStack {
                    Text("Start Studying")
                    Image(systemName: "chevron.right")
                }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(.black.opacity(0.2),
                            in: RoundedRectangle(cornerRadius: AppTheme.cardCornerRadius))
            }
            .buttonStyle(.plain)
            .disabled(!isStartEnabled)
            .opacity(isStartEnabled ? 1 : 0.5)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .padding(.bottom, 20)
        .background {
            UnevenRoundedRectangle(bottomLeadingRadius: 28, bottomTrailingRadius: 28)
                .fill(AppTheme.red)
                .ignoresSafeArea(edges: .top)
        }
    }
}

#Preview {
    HomeHeaderView(isStartEnabled: true) { }
}
