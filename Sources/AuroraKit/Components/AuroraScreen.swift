
import SwiftUI
import Aurora

public struct AuroraScreen<Content: View>: View {

    private let theme: AuroraTheme
    private let showGlow: Bool
    private let content: Content

    public init(
        theme: AuroraTheme = .midnight,
        showGlow: Bool = true,
        @ViewBuilder content: () -> Content
    ) {
        self.theme = theme
        self.showGlow = showGlow
        self.content = content()
    }

    public var body: some View {
        ZStack {
            theme.background
                .ignoresSafeArea()

            content
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay {
            if showGlow {
                AuroraGlow(.standard)
                    .palette(.appleIntelligence)
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
            }
        }
    }
}
