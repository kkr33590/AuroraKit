
import SwiftUI
import CoreText

public enum AuroraTypography {

    public static let fontName = "ProductSans-BoldItalic"

    private static let registerFont: Void = {
        guard let url = Bundle.module.url(
            forResource: "ProductSans-BoldItalic",
            withExtension: "ttf"
        ) else {
            assertionFailure("Product Sans font file missing")
            return
        }

        var error: Unmanaged<CFError>?

        let success = CTFontManagerRegisterFontsForURL(
            url as CFURL,
            .process,
            &error
        )

        if !success, let error {
            print("AuroraKit Font Error:", error.takeRetainedValue())
        }
    }()

    public static func custom(
        size: CGFloat
    ) -> Font {
        _ = registerFont

        return .custom(
            fontName,
            size: size,
            relativeTo: .body
        )
    }

    public static func largeTitle() -> Font {
        custom(size: 34)
    }

    public static func title() -> Font {
        custom(size: 28)
    }

    public static func headline() -> Font {
        custom(size: 20)
    }

    public static func body() -> Font {
        custom(size: 16)
    }

    public static func caption() -> Font {
        custom(size: 12)
    }
}
