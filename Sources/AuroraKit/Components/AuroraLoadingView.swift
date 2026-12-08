
import SwiftUI
import Aurora

public struct AuroraLoadingView: View {

    private let message: String

    public init(message: String = "Loading...") {
        self.message = message
    }

    public var body: some View {
        VStack(spacing: 18) {
            AuroraGlow(.standard)
                .mood(.thinking)
                .frame(width: 130, height: 130)

            AuroraText(message)
                .mood(.thinking)
                .font(.system(
                    size: 18,
                    weight: .semibold,
                    design: .rounded
                ))
        }
        .padding(24)
    }
}
