//
//  StyledStringBuilder.swift
//  Rainbow
//
//  Created by Performance Optimization on 2025-07-11.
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

import Foundation

/// High-performance string builder for Rainbow styling (available in v4.2.0+)
/// Uses lazy evaluation to minimize string copying in chained calls
package struct StyledStringBuilder {
    private let text: String
    private var color: ColorType?
    private var backgroundColor: BackgroundColorType?
    private var styles: [Style] = []
    
    init(_ text: String) {
        self.text = text
    }
    
    private init(text: String, color: ColorType?, backgroundColor: BackgroundColorType?, styles: [Style]) {
        self.text = text
        self.color = color
        self.backgroundColor = backgroundColor
        self.styles = styles
    }
    
    // MARK: - Color Methods
    
    package func applyingColor(_ color: ColorType) -> StyledStringBuilder {
        return StyledStringBuilder(text: text, color: color, backgroundColor: backgroundColor, styles: styles)
    }
    
    package func applyingBackgroundColor(_ backgroundColor: BackgroundColorType) -> StyledStringBuilder {
        return StyledStringBuilder(text: text, color: color, backgroundColor: backgroundColor, styles: styles)
    }
    
    package func applyingStyle(_ style: Style) -> StyledStringBuilder {
        var newStyles = styles
        newStyles.append(style)
        return StyledStringBuilder(text: text, color: color, backgroundColor: backgroundColor, styles: newStyles)
    }
    
    // MARK: - Convenience Color Properties
    
    package var black: StyledStringBuilder { return applyingColor(.named(.black)) }
    package var red: StyledStringBuilder { return applyingColor(.named(.red)) }
    package var green: StyledStringBuilder { return applyingColor(.named(.green)) }
    package var yellow: StyledStringBuilder { return applyingColor(.named(.yellow)) }
    package var blue: StyledStringBuilder { return applyingColor(.named(.blue)) }
    package var magenta: StyledStringBuilder { return applyingColor(.named(.magenta)) }
    package var cyan: StyledStringBuilder { return applyingColor(.named(.cyan)) }
    package var white: StyledStringBuilder { return applyingColor(.named(.white)) }
    package var lightBlack: StyledStringBuilder { return applyingColor(.named(.lightBlack)) }
    package var lightRed: StyledStringBuilder { return applyingColor(.named(.lightRed)) }
    package var lightGreen: StyledStringBuilder { return applyingColor(.named(.lightGreen)) }
    package var lightYellow: StyledStringBuilder { return applyingColor(.named(.lightYellow)) }
    package var lightBlue: StyledStringBuilder { return applyingColor(.named(.lightBlue)) }
    package var lightMagenta: StyledStringBuilder { return applyingColor(.named(.lightMagenta)) }
    package var lightCyan: StyledStringBuilder { return applyingColor(.named(.lightCyan)) }
    package var lightWhite: StyledStringBuilder { return applyingColor(.named(.lightWhite)) }
    
    // MARK: - Convenience Background Color Properties
    
    package var onBlack: StyledStringBuilder { return applyingBackgroundColor(.named(.black)) }
    package var onRed: StyledStringBuilder { return applyingBackgroundColor(.named(.red)) }
    package var onGreen: StyledStringBuilder { return applyingBackgroundColor(.named(.green)) }
    package var onYellow: StyledStringBuilder { return applyingBackgroundColor(.named(.yellow)) }
    package var onBlue: StyledStringBuilder { return applyingBackgroundColor(.named(.blue)) }
    package var onMagenta: StyledStringBuilder { return applyingBackgroundColor(.named(.magenta)) }
    package var onCyan: StyledStringBuilder { return applyingBackgroundColor(.named(.cyan)) }
    package var onWhite: StyledStringBuilder { return applyingBackgroundColor(.named(.white)) }
    package var onLightBlack: StyledStringBuilder { return applyingBackgroundColor(.named(.lightBlack)) }
    package var onLightRed: StyledStringBuilder { return applyingBackgroundColor(.named(.lightRed)) }
    package var onLightGreen: StyledStringBuilder { return applyingBackgroundColor(.named(.lightGreen)) }
    package var onLightYellow: StyledStringBuilder { return applyingBackgroundColor(.named(.lightYellow)) }
    package var onLightBlue: StyledStringBuilder { return applyingBackgroundColor(.named(.lightBlue)) }
    package var onLightMagenta: StyledStringBuilder { return applyingBackgroundColor(.named(.lightMagenta)) }
    package var onLightCyan: StyledStringBuilder { return applyingBackgroundColor(.named(.lightCyan)) }
    package var onLightWhite: StyledStringBuilder { return applyingBackgroundColor(.named(.lightWhite)) }
    
    // MARK: - Convenience Style Properties
    
    package var bold: StyledStringBuilder { return applyingStyle(.bold) }
    package var dim: StyledStringBuilder { return applyingStyle(.dim) }
    package var italic: StyledStringBuilder { return applyingStyle(.italic) }
    package var underline: StyledStringBuilder { return applyingStyle(.underline) }
    package var blink: StyledStringBuilder { return applyingStyle(.blink) }
    package var swap: StyledStringBuilder { return applyingStyle(.swap) }
    
    // MARK: - Advanced Color Methods
    
    package func bit8(_ color: UInt8) -> StyledStringBuilder {
        return applyingColor(.bit8(color))
    }
    
    package func bit24(_ color: RGB) -> StyledStringBuilder {
        return applyingColor(.bit24(color))
    }
    
    package func bit24(_ red: UInt8, _ green: UInt8, _ blue: UInt8) -> StyledStringBuilder {
        return applyingColor(.bit24((red, green, blue)))
    }
    
    package func hex(_ color: String, to target: HexColorTarget = .bit8Approximated) -> StyledStringBuilder {
        guard let converter = ColorApproximation(color: color) else { return self }
        return applyingColor(converter.convert(to: target))
    }
    
    package func hex(_ color: UInt32, to target: HexColorTarget = .bit8Approximated) -> StyledStringBuilder {
        guard let converter = ColorApproximation(color: color) else { return self }
        return applyingColor(converter.convert(to: target))
    }
    
    package func onBit8(_ color: UInt8) -> StyledStringBuilder {
        return applyingBackgroundColor(.bit8(color))
    }
    
    package func onBit24(_ color: RGB) -> StyledStringBuilder {
        return applyingBackgroundColor(.bit24(color))
    }
    
    package func onBit24(_ red: UInt8, _ green: UInt8, _ blue: UInt8) -> StyledStringBuilder {
        return applyingBackgroundColor(.bit24((red, green, blue)))
    }
    
    package func onHex(_ color: String, to target: HexColorTarget = .bit8Approximated) -> StyledStringBuilder {
        guard let converter = ColorApproximation(color: color) else { return self }
        return applyingBackgroundColor(converter.convert(to: target))
    }
    
    package func onHex(_ color: UInt32, to target: HexColorTarget = .bit8Approximated) -> StyledStringBuilder {
        guard let converter = ColorApproximation(color: color) else { return self }
        return applyingBackgroundColor(converter.convert(to: target))
    }
    
    // MARK: - Batch Operations
    
    package func applyingMultipleStyles(_ styles: [Style]) -> StyledStringBuilder {
        var newStyles = self.styles
        newStyles.append(contentsOf: styles)
        return StyledStringBuilder(text: text, color: color, backgroundColor: backgroundColor, styles: newStyles)
    }
    
    package func applyingAll(color: ColorType?, backgroundColor: BackgroundColorType?, styles: [Style]) -> StyledStringBuilder {
        let finalColor = color ?? self.color
        let finalBackgroundColor = backgroundColor ?? self.backgroundColor
        var finalStyles = self.styles
        finalStyles.append(contentsOf: styles)
        return StyledStringBuilder(text: text, color: finalColor, backgroundColor: finalBackgroundColor, styles: finalStyles)
    }
    
    // MARK: - Output Generation
    
    /// Generate the final styled string
    /// This is where the actual string processing happens (lazy evaluation)
    package func build() -> String {
        guard Rainbow.enabled else { return text }
        
        let segment = Rainbow.Segment(
            text: text,
            color: color,
            backgroundColor: backgroundColor,
            styles: styles.isEmpty ? nil : styles
        )
        
        let entry = Rainbow.Entry(segments: [segment])
        return Rainbow.generateString(for: entry)
    }
    
    /// Get the plain text without any styling
    package var plainText: String {
        return text
    }
}

// MARK: - String Extension for Builder Pattern
extension String {
    /// Create a StyledStringBuilder for high-performance chaining (available in v4.2.0+)
    package var styled: StyledStringBuilder {
        return StyledStringBuilder(self)
    }
}

// MARK: - CustomStringConvertible
extension StyledStringBuilder: CustomStringConvertible {
    package var description: String {
        return build()
    }
}

// MARK: - Equatable
extension StyledStringBuilder: Equatable {
    package static func == (lhs: StyledStringBuilder, rhs: StyledStringBuilder) -> Bool {
        return lhs.text == rhs.text &&
               lhs.color == rhs.color &&
               lhs.backgroundColor == rhs.backgroundColor &&
               lhs.styles == rhs.styles
    }
}