
# AuroraKit

A reusable premium SwiftUI design system powered by Aurora.

## Requirements

- iOS 17+
- macOS 14+
- Swift 6.2+
- Xcode 26+

## Features

- Aurora animated glow effects
- Glassmorphism cards
- Gradient buttons
- Reusable themes
- Animated loading views
- Aurora typography
- Swift Package Manager support

## Installation

Add this dependency to your Package.swift:

```swift
.package(
    url: "https://github.com/YOUR_USERNAME/AuroraKit.git",
    from: "1.0.0"
)
```

Add AuroraKit to your target dependencies:

```swift
.product(name: "AuroraKit", package: "AuroraKit")
```

## Import

```swift
import SwiftUI
import AuroraKit
```

## Example

```swift
struct ContentView: View {
    var body: some View {
        AuroraScreen {
            VStack(spacing: 24) {
                AuroraHeading("Welcome")

                AuroraGlassCard {
                    Text("Premium SwiftUI UI")
                        .foregroundStyle(.white)
                }

                AuroraButton(
                    "Get Started",
                    icon: "arrow.right"
                ) {
                    print("Started")
                }
            }
            .padding()
        }
    }
}
```

## Themes

```swift
AuroraTheme.midnight
AuroraTheme.ocean
AuroraTheme.light
```

## Credits

AuroraKit uses the Aurora SwiftUI library:

https://github.com/tornikegomareli/Aurora

Original Aurora is licensed under MIT.
See its repository for the original license.

## License

MIT
