//
//  ModesExtractor.swift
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

internal import ECMA
internal import ECMA_48

struct ConsoleEntryParser {

    let text: String
}

extension ConsoleEntryParser {

    func parse() -> Rainbow.Entry {
        var segments = [Rainbow.Segment]()
        ECMA.`48`.SGR.Selection.forEach(in: text) { parameters, piece in
            // Only a sequence at the end of the text has nothing after it; the original gives no segment for it.
            if piece.isEmpty, piece.startIndex == text.endIndex { return }
            let codes = codes(parameters)
            if piece.isEmpty, codes.isEmpty { return }
            let modes = ConsoleCodesParser().parse(modeCodes: codes)
            segments.append(
                .init(text: String(piece), color: modes.color, backgroundColor: modes.backgroundColor, styles: modes.styles)
            )
        }
        return Rainbow.Entry(segments: segments)
    }

    /// The codes of the parameters as written, up to the first that is no code; an empty one is 0.
    func codes(_ parameters: Substring?) -> [UInt8] {
        guard let parameters, !parameters.isEmpty else { return [] }
        var codes = [UInt8]()
        var code: UInt8 = 0
        for byte in parameters.utf8 {
            if byte == UInt8(ascii: ";") {
                codes.append(code)
                code = 0
                continue
            }
            let (shifted, tooLarge) = code.multipliedReportingOverflow(by: 10)
            let (next, stillTooLarge) = shifted.addingReportingOverflow(byte &- UInt8(ascii: "0"))
            guard byte <= UInt8(ascii: "9"), !tooLarge, !stillTooLarge else { return codes }
            code = next
        }
        codes.append(code)
        return codes
    }
}
