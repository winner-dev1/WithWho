import SwiftUI

/// A friendly placeholder shown when a list has no items.
struct EmptyStateView: View {
    let systemImage: String
    let title: String
    let message: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    /// Optional custom image, such as the app logo. Replaces the system symbol when set.
    var image: Image? = nil

    var body: some View {
        VStack(spacing: 16) {
            if let image {
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
                    .padding(.bottom, 4)
            } else {
                Image(systemName: systemImage)
                    .font(.system(size: 64))
                    .foregroundStyle(Theme.accent)
                    .padding(.bottom, 4)
            }

            Text(title)
                .font(.title2.weight(.bold))
                .foregroundColor(Theme.textPrimary)
                .multilineTextAlignment(.center)

            Text(message)
                .font(.body)
                .foregroundColor(Theme.textSecondary)
                .multilineTextAlignment(.center)

            if let actionTitle, let action {
                Button(action: action) {
                    Label(actionTitle, systemImage: "plus")
                        .font(.headline)
                        .padding(.horizontal, 8)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding(.top, 8)
            }
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct EmptyStateView_Previews: PreviewProvider {
    static var previews: some View {
        EmptyStateView(
            systemImage: "shippingbox",
            title: "Nothing is lent out",
            message: "Add the first thing you lend to a friend.",
            actionTitle: "Add your first item",
            action: {}
        )
    }
}
