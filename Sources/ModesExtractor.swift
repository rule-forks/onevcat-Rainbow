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
        var selections = ECMA.`48`.SGR.Selection.reading(text)
        if selections.last?.text.isEmpty == true { selections.removeLast() }
        for selection in selections {
            let codes = codes(selection.parameters)
            if selection.text.isEmpty, codes.isEmpty { continue }
            let modes = ConsoleCodesParser().parse(modeCodes: codes)
            segments.append(
                .init(text: selection.text, color: modes.color, backgroundColor: modes.backgroundColor, styles: modes.styles)
            )
        }
        return Rainbow.Entry(segments: segments)
    }

    func codes(_ parameters: [String]) -> [UInt8] {
        if parameters == [""] { return [] }
        var codes = [UInt8]()
        for parameter in parameters {
            guard let code = parameter.isEmpty ? 0 : UInt8(parameter) else { break }
            codes.append(code)
        }
        return codes
    }
}
