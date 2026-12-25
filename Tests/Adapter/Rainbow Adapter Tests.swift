import Rainbow
import Testing

@Suite
struct `Rainbow Adapter Tests` {
    @Test
    func `a control sequence that styles nothing keeps the text after it`() {
        let segments = Rainbow.extractEntry(for: "\u{001B}[2Kloading\u{001B}[31mred\u{001B}[0m").segments
        #expect(segments.map(\.text) == ["\u{001B}[2Kloading", "red"])
        #expect(segments.last?.color == .named(.red))
    }

    @Test
    func `a link stays whole`() {
        let link = "\u{001B}]8;;https://rule.codes\u{0007}home\u{001B}]8;;\u{0007}"
        #expect(link.raw == link)
    }

    @Test
    func `an empty parameter is zero, as in the standard`() {
        let segments = Rainbow.extractEntry(for: "\u{001B}[1;;4mx").segments
        #expect(segments.first?.styles == [.underline])
    }
}
