//
//  Rainbow.swift
//  Rainbow
//
//  Created by Wei Wang on 15/12/22.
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

extension Rainbow {
    public struct Segment {
        public var text: String
        public var color: ColorType?
        public var backgroundColor: BackgroundColorType?
        public var styles: [Style]?

        public init(text: String, color: ColorType? = nil, backgroundColor: BackgroundColorType? = nil, styles: [Style]? = nil) {
            self.text = text
            self.color = color
            self.backgroundColor = backgroundColor
            self.styles = styles
        }
    }
}

extension Rainbow.Segment {
    public var isPlain: Bool {
        color == nil && backgroundColor == nil && (styles?.isEmpty != false || styles == [.default])
    }

    mutating func update(with input: ParseResult, overwriteColor: Bool) {
        if input.resetsAttributes {
            color = nil
            backgroundColor = nil
            styles = nil
        }
        if isPlain {
            styles = nil
        }

        if let color = input.color, self.color == nil || overwriteColor {
            self.color = color
        }
        if let backgroundColor = input.backgroundColor, self.backgroundColor == nil || overwriteColor {
            self.backgroundColor = backgroundColor
        }

        var styles = self.styles ?? []
        if let s = input.styles {
            styles += s
        }
        self.styles = styles
    }
}
