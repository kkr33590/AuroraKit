
import SwiftUI

public struct AuroraButton: View {

    private let title: String
    private let icon: String?
    private let theme: AuroraTheme
    private let action: () -> Void

    public init(
        _ title: String,
        icon: String? = nil,
        theme: AuroraTheme = .midnight,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.icon = icon
        self.theme = theme
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let icon {
                    Image(systemName: icon)
                }

                Text(title)
                    .fontWeight(.semibold)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background {
                LinearGradient(
                    colors: [
                        theme.primary,
                        theme.secondary
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            }
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }
}
