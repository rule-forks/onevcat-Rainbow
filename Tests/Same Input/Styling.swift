import Rainbow

/// The calls that style a string and that take styles from it.
enum Styling {
    static func apply(_ call: Document.Call, to text: String) -> String {
        switch call {
        case .color(let index): text.applyingColor(NamedColor.allCases[index % NamedColor.allCases.count])
        case .background(let index):
            text.applyingBackgroundColor(NamedBackgroundColor.allCases[index % NamedBackgroundColor.allCases.count])
        case .style(let index): text.applyingStyle(Style(rawValue: UInt8(index % 8)) ?? .strikethrough)
        case .bit8(let color): text.bit8(color).onBit8(~color)
        case .bit24(let red, let green, let blue): text.bit24(red, green, blue).onBit24(blue, red, green)
        case .hex(let color): text.hex(color).onHex(color, to: .bit24)
        case .hexText(let color): text.hex(color, to: .bit24).onHex(color)
        case .hsl(let hue, let saturation, let lightness):
            text.hsl(hue, saturation, lightness, to: .bit24).onHsl(hue, saturation, lightness)
        case .remove(let index):
            switch index % 3 {
            case 0: text.clearColor
            case 1: text.clearBackgroundColor
            default: text.clearStyles
            }
        }
    }

    static func steps(_ document: Document) -> String {
        Rainbow.enabled = true
        Rainbow.outputTarget = .console
        var text = document.text
        var results = ""
        for call in document.calls {
            text = apply(call, to: text)
            results += String(reflecting: text) + "\n"
        }
        return results + Reading.parts(text)
    }

    static func removals(_ text: String) -> String {
        Rainbow.enabled = true
        Rainbow.outputTarget = .console
        let results = [
            text.removingColor(), text.removingBackgroundColor(), text.removingAllStyles(), text.removingStyle(.bold), text.red.bold,
            text.clearColor.onBlue.underline,
        ]
        return results.map { String(reflecting: $0) }.joined(separator: "\n")
    }
}
