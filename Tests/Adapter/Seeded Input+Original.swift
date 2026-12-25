@preconcurrency import Original

extension `Seeded Input` {
    /// What the original gives for this input: the text and its segments before the calls, the text after each call, and both at the end.
    func original() -> [String] {
        Rainbow.enabled = true
        Rainbow.outputTarget = .console
        var text = self.text
        var results = [text.raw, Self.originalSegments(text)]
        for call in calls {
            switch call {
            case .color(let index): text = text.applyingColor(NamedColor.allCases[Int(index) % NamedColor.allCases.count])
            case .background(let index):
                text = text.applyingBackgroundColor(NamedBackgroundColor.allCases[Int(index) % NamedBackgroundColor.allCases.count])
            case .style(let index): text = text.applyingStyle(Style(rawValue: index % 8) ?? .strikethrough)
            case .bit8(let color): text = text.bit8(color).onBit8(~color)
            case .bit24(let red, let green, let blue): text = text.bit24(red, green, blue).onBit24(blue, red, green)
            case .hex(let color): text = text.hex(color).onHex(color, to: .bit24)
            case .hsl(let hue, let saturation, let lightness):
                text = text.hsl(hue, saturation, lightness, to: .bit24).onHsl(hue, saturation, lightness)
            case .remove(let index):
                switch index % 3 {
                case 0: text = text.clearColor
                case 1: text = text.clearBackgroundColor
                default: text = text.clearStyles
                }
            }
            results.append(text)
        }
        return results + [text.raw, Self.originalSegments(text)]
    }

    static func originalSegments(_ text: String) -> String {
        Rainbow.extractEntry(for: text).segments
            .map { "\($0.text)|\($0.color?.value ?? [])|\($0.backgroundColor?.value ?? [])|\($0.styles?.map(\.rawValue) ?? [])" }
            .joined(separator: "\n")
    }
}
