
import SwiftUI

public struct AuroraGlassCard<Content: View>: View {

    private let cornerRadius: CGFloat
    private let content: Content

    public init(
        cornerRadius: CGFloat = 24,
        @ViewBuilder content: () -> Content
    ) {
        self.cornerRadius = cornerRadius
        self.content = content()
    }

    public var body: some View {
        content
            .padding(20)
            .background(.ultraThinMaterial)
            .background(Color.white.opacity(0.035))
            .clipShape(
                RoundedRectangle(cornerRadius: cornerRadius)
            )
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(
                        Color.white.opacity(0.12),
                        lineWidth: 1
                    )
            }
    }
}
