
import SwiftUI
import Aurora

public struct AuroraHeading: View {

    private let title: String
    private let theme: AuroraTheme

    public init(
        _ title: String,
        theme: AuroraTheme = .midnight
    ) {
        self.title = title
        self.theme = theme
    }

    public var body: some View {
        Text(title)
            .font(.system(
                size: 30,
                weight: .bold,
                design: .rounded
            ))
            .foregroundStyle(
                LinearGradient(
                    colors: [
                        theme.text,
                        theme.accent
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
    }
}
