//
//  String+Rainbow.swift
//  Rainbow
//
//  Created by Wei Wang on 15/12/23.
//
//  Copyright (c) 2018 Wei Wang <onevcat@gmail.com>
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in
//  all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
//  THE SOFTWARE.

extension String {

    public func applyingColor(_ color: NamedColor) -> String {
        return applyingColor(.named(color))
    }

    public func applyingColor(_ color: ColorType) -> String {
        return applyingCodes(color)
    }

    public func removingColor() -> String {
        return removing(\.color)
    }

    public func applyingBackgroundColor(_ color: NamedBackgroundColor) -> String {
        return applyingBackgroundColor(.named(color))
    }

    public func applyingBackgroundColor(_ color: BackgroundColorType) -> String {
        return applyingCodes(color)
    }

    public func removingBackgroundColor() -> String {
        return removing(\.backgroundColor)
    }

    public func applyingStyle(_ style: Style) -> String {
        return applyingCodes(style)
    }

    public func removingStyle(_ style: Style) -> String {
        return removing(\.styles, value: style)
    }

    public func removingAllStyles() -> String {
        return removing(\.styles)
    }

    public func applyingCodes(_ codes: any ModeCode...) -> String {
        applyingCodesArray(codes)
    }

    public func removing<T>(_ keyPath: WritableKeyPath<Rainbow.Segment, T?>) -> String {
        guard Rainbow.enabled else {
            return self
        }

        var entry = ConsoleEntryParser(text: self).parse()
        entry.segments = entry.segments.map {
            var s = $0
            s[keyPath: keyPath] = nil
            return s
        }

        return Rainbow.generateString(for: entry)
    }

    public func removing<E>(
        _ keyPath: WritableKeyPath<Rainbow.Segment, Array<E>?>,
        value: E
    ) -> String where E: Equatable {
        guard Rainbow.enabled else {
            return self
        }

        var entry = ConsoleEntryParser(text: self).parse()
        entry.segments = entry.segments.map {
            var s = $0
            if let v = s[keyPath: keyPath] {
                s[keyPath: keyPath] = v.filter { value != $0 }
            }

            return s
        }

        return Rainbow.generateString(for: entry)
    }
}

extension String {
    public var black: String { return applyingColor(.black) }
    public var red: String { return applyingColor(.red) }
    public var green: String { return applyingColor(.green) }
    public var yellow: String { return applyingColor(.yellow) }
    public var blue: String { return applyingColor(.blue) }
    public var magenta: String { return applyingColor(.magenta) }
    public var cyan: String { return applyingColor(.cyan) }
    public var white: String { return applyingColor(.white) }
    public var lightBlack: String { return applyingColor(.lightBlack) }
    public var lightRed: String { return applyingColor(.lightRed) }
    public var lightGreen: String { return applyingColor(.lightGreen) }
    public var lightYellow: String { return applyingColor(.lightYellow) }
    public var lightBlue: String { return applyingColor(.lightBlue) }
    public var lightMagenta: String { return applyingColor(.lightMagenta) }
    public var lightCyan: String { return applyingColor(.lightCyan) }
    public var lightWhite: String { return applyingColor(.lightWhite) }
    public func bit8(_ color: UInt8) -> String { return applyingColor(.bit8(color)) }
    public func bit24(_ color: RGB) -> String { return applyingColor(.bit24(color)) }
    public func bit24(_ red: UInt8, _ green: UInt8, _ blue: UInt8) -> String { return bit24((red, green, blue)) }

    public func hex(_ color: String, to target: HexColorTarget = .bit8Approximated) -> String {
        guard let converter = ColorApproximation(color: color) else { return self }
        return applyingColor(converter.convert(to: target))
    }

    public func hex(_ color: UInt32, to target: HexColorTarget = .bit8Approximated) -> String {
        guard let converter = ColorApproximation(color: color) else { return self }
        return applyingColor(converter.convert(to: target))
    }

    public func hsl(_ hue: Double, _ saturation: Double, _ lightness: Double, to target: HexColorTarget = .bit8Approximated) -> String {
        let converter = HSLColorConverter(hue: hue, saturation: saturation, lightness: lightness)
        let rgb = converter.toRGB()

        switch target {
        case .bit8Approximated:
            let hexValue = (UInt32(rgb.0) << 16) | (UInt32(rgb.1) << 8) | UInt32(rgb.2)
            guard let approximator = ColorApproximation(color: hexValue) else { return self }
            return applyingColor(approximator.convert(to: .bit8Approximated))

        case .bit24:
            return applyingColor(.bit24(rgb))
        }
    }

    public func hsl(_ hsl: HSL, to target: HexColorTarget = .bit8Approximated) -> String {
        return self.hsl(hsl.hue, hsl.saturation, hsl.lightness, to: target)
    }
}

extension String {
    public var onBlack: String { return applyingBackgroundColor(.black) }
    public var onRed: String { return applyingBackgroundColor(.red) }
    public var onGreen: String { return applyingBackgroundColor(.green) }
    public var onYellow: String { return applyingBackgroundColor(.yellow) }
    public var onBlue: String { return applyingBackgroundColor(.blue) }
    public var onMagenta: String { return applyingBackgroundColor(.magenta) }
    public var onCyan: String { return applyingBackgroundColor(.cyan) }
    public var onWhite: String { return applyingBackgroundColor(.white) }
    public var onLightBlack: String { return applyingBackgroundColor(.lightBlack) }
    public var onLightRed: String { return applyingBackgroundColor(.lightRed) }
    public var onLightGreen: String { return applyingBackgroundColor(.lightGreen) }
    public var onLightYellow: String { return applyingBackgroundColor(.lightYellow) }
    public var onLightBlue: String { return applyingBackgroundColor(.lightBlue) }
    public var onLightMagenta: String { return applyingBackgroundColor(.lightMagenta) }
    public var onLightCyan: String { return applyingBackgroundColor(.lightCyan) }
    public var onLightWhite: String { return applyingBackgroundColor(.lightWhite) }

    public func onBit8(_ color: UInt8) -> String { return applyingBackgroundColor(.bit8(color)) }
    public func onBit24(_ color: RGB) -> String { return applyingBackgroundColor(.bit24(color)) }
    public func onBit24(_ red: UInt8, _ green: UInt8, _ blue: UInt8) -> String { return onBit24((red, green, blue)) }

    public func onHex(_ color: String, to target: HexColorTarget = .bit8Approximated) -> String {
        guard let converter = ColorApproximation(color: color) else { return self }
        return applyingBackgroundColor(converter.convert(to: target))
    }

    public func onHex(_ color: UInt32, to target: HexColorTarget = .bit8Approximated) -> String {
        guard let converter = ColorApproximation(color: color) else { return self }
        return applyingBackgroundColor(converter.convert(to: target))
    }

    public func onHsl(_ hue: Double, _ saturation: Double, _ lightness: Double, to target: HexColorTarget = .bit8Approximated) -> String {
        let converter = HSLColorConverter(hue: hue, saturation: saturation, lightness: lightness)
        let rgb = converter.toRGB()

        switch target {
        case .bit8Approximated:
            let hexValue = (UInt32(rgb.0) << 16) | (UInt32(rgb.1) << 8) | UInt32(rgb.2)
            guard let approximator = ColorApproximation(color: hexValue) else { return self }
            return applyingBackgroundColor(approximator.convert(to: target))

        case .bit24:
            return applyingBackgroundColor(.bit24(rgb))
        }
    }

    public func onHsl(_ hsl: HSL, to target: HexColorTarget = .bit8Approximated) -> String {
        return self.onHsl(hsl.hue, hsl.saturation, hsl.lightness, to: target)
    }
}

extension String {
    public var bold: String { return applyingStyle(.bold) }
    public var dim: String { return applyingStyle(.dim) }
    public var italic: String { return applyingStyle(.italic) }
    public var underline: String { return applyingStyle(.underline) }
    public var blink: String { return applyingStyle(.blink) }
    public var swap: String { return applyingStyle(.swap) }
    public var strikethrough: String { return applyingStyle(.strikethrough) }
}

extension String {
    public var clearColor: String { return removingColor() }
    public var clearBackgroundColor: String { return removingBackgroundColor() }
    public var clearStyles: String { return removingAllStyles() }
}

extension String {
    public var raw: String {
        return Rainbow.extractEntry(for: self).plainText
    }

    public func applyingStyles(_ styles: [Style]) -> String {
        guard !styles.isEmpty else { return self }
        return applyingCodesArray(styles)
    }

    public func applyingAll(color: ColorType? = nil, backgroundColor: BackgroundColorType? = nil, styles: [Style] = []) -> String {
        var codes: [any ModeCode] = []
        if let color {
            codes.append(color)
        }
        if let backgroundColor {
            codes.append(backgroundColor)
        }
        codes.append(contentsOf: styles)
        return applyingCodesArray(codes)
    }

    private func applyingCodesArray(_ codes: [any ModeCode]) -> String {
        guard Rainbow.enabled, !codes.isEmpty else { return self }

        var entry = ConsoleEntryParser(text: self).parse()
        let input = ConsoleCodesParser().parse(modeCodes: codes.flatMap { $0.value })
        let isSingle = entry.segments.count == 1
        entry.segments = entry.segments.map {
            var segment = $0
            segment.update(with: input, overwriteColor: isSingle)
            return segment
        }
        return Rainbow.generateString(for: entry)
    }
}
