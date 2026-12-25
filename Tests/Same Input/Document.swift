/// One input: a string of words, style sequences and everything else a terminal may be sent, and calls that style it.
struct Document {
    var parts: [Part]
    var calls: [Call]

    enum Part {
        /// Text without an escape character.
        case word(String)
        /// A control sequence that sets styles: its introducer and its parameters.
        case sequence(introducer: String, parameters: [String])
        /// A control sequence that sets no style, a broken one or an unfinished one.
        case other(String)
    }

    enum Call {
        case color(Int)
        case background(Int)
        case style(Int)
        case bit8(UInt8)
        case bit24(UInt8, UInt8, UInt8)
        case hex(UInt32)
        case hexText(String)
        case hsl(Double, Double, Double)
        case remove(Int)
    }

    var text: String {
        parts.map { part in
            switch part {
            case .word(let word): word
            case .sequence(let introducer, let parameters): introducer + parameters.joined(separator: ";") + "m"
            case .other(let other): other
            }
        }
        .joined()
    }
}

extension Document {
    static let words = [
        "", "a", "m", "[1m", "0;1", "two words", "line\nbreak", "\r\n", "\t", "é", "e\u{0301}", "👩‍👩‍👧", "日本語", "\u{00A0}", "🇳🇱",
        "\u{0301}x", "\u{200D}", "Ωμέγα", "עברית",
    ]

    static let others = [
        "\u{001B}[2K", "\u{001B}[1A", "\u{001B}[?25l", "\u{001B}[?1049h", "\u{001B}[10;20H", "\u{001B}[>4;2m", "\u{001B}[ q",
        "\u{001B}]0;title\u{0007}", "\u{001B}]8;;https://rule.codes\u{0007}", "\u{001B}]8;;\u{001B}\\", "\u{001B}(B", "\u{001B}7",
        "\u{001B}", "\u{001B}\u{001B}", "\u{001B}[", "\u{001B}[31", "\u{001B}[1;é", "\u{001B}x", "\u{001B}[38:5:1m", "\u{001B}[3x1m",
    ]

    init(_ random: inout Random) {
        parts = []
        for _ in 0..<random.number(0...5) {
            if random.chance(60) { parts.append(Self.sequence(&random)) }
            if random.chance(12) { parts.append(.other(random.pick(Self.others))) }
            parts.append(.word(random.pick(Self.words)))
        }
        calls = []
        for _ in 0..<random.number(1...6) { calls.append(Self.call(&random)) }
    }

    static func sequence(_ random: inout Random) -> Part {
        var parameters: [String] = []
        for _ in 0..<random.number(0...3) {
            switch random.number(0...9) {
            case 0: parameters += ["38", "5", byte(&random)]
            case 1: parameters += ["48", "5", byte(&random)]
            case 2: parameters += ["38", "2", byte(&random), byte(&random), byte(&random)]
            case 3: parameters += ["48", "2", byte(&random), byte(&random), byte(&random)]
            case 4: parameters += [byte(&random)]
            case 5: parameters += [String(random.number(30...49))]
            case 6: parameters += [String(random.number(90...107))]
            case 7: parameters += [random.pick(["38", "48", "38;5", "38;2", "48;2;1;2", "01", "007", "256", "1000"])]
            case 8 where random.chance(40): parameters += [""]
            default: parameters += [String(random.number(0...9))]
            }
        }
        if parameters.isEmpty { parameters = [""] }
        return .sequence(introducer: random.chance(4) ? "\u{009B}" : "\u{001B}[", parameters: parameters)
    }

    static func byte(_ random: inout Random) -> String {
        String(random.number(0...255))
    }

    static func channel(_ random: inout Random) -> UInt8 {
        UInt8(random.number(0...255))
    }

    static func measure(_ random: inout Random, _ limit: Int) -> Double {
        if random.chance(20) { return Double(random.number(-2 * limit...3 * limit)) }
        if random.chance(30) { return Double(random.number(0...limit * 1000)) / 1000 }
        return Double(random.number(0...limit))
    }

    static func call(_ random: inout Random) -> Call {
        switch random.number(0...8) {
        case 0: .color(random.number(0...99))
        case 1: .background(random.number(0...99))
        case 2: .style(random.number(0...99))
        case 3: .bit8(channel(&random))
        case 4: .bit24(channel(&random), channel(&random), channel(&random))
        case 5: .hex(UInt32(random.number(0...0x1FF_FFFF)))
        case 6:
            .hexText(random.pick(["#fff", "FF8800", "0x123456", "#abcdef", "abc", "#12345", "", "#", "zzzzzz", "#1234567"]))
        case 7: .hsl(measure(&random, 360), measure(&random, 100), measure(&random, 100))
        default: .remove(random.number(0...99))
        }
    }
}
