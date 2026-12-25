/// The input of the comparison with the original: text with style sequences, and calls that style it.
struct `Seeded Input` {
    enum Call {
        case color(UInt8)
        case background(UInt8)
        case style(UInt8)
        case bit8(UInt8)
        case bit24(UInt8, UInt8, UInt8)
        case hex(UInt32)
        case hsl(Double, Double, Double)
        case remove(UInt8)
    }

    var text: String
    var calls: [Call]
}

extension `Seeded Input` {
    /// SplitMix64: one seed gives the same input on every machine.
    struct Generator: RandomNumberGenerator {
        var state: UInt64

        mutating func next() -> UInt64 {
            state &+= 0x9E37_79B9_7F4A_7C15
            var mixed = state
            mixed = (mixed ^ (mixed >> 30)) &* 0xBF58_476D_1CE4_E5B9
            mixed = (mixed ^ (mixed >> 27)) &* 0x94D0_49BB_1331_11EB
            return mixed ^ (mixed >> 31)
        }
    }

    init(using generator: inout Generator) {
        text = ""
        for _ in 0..<Int.random(in: 0...4, using: &generator) {
            if Int.random(in: 0..<3, using: &generator) > 0 { text += Self.sequence(using: &generator) }
            text += Self.words.randomElement(using: &generator) ?? ""
        }
        calls = (0..<Int.random(in: 1...6, using: &generator)).map { _ in Self.call(using: &generator) }
    }

    static let words = ["", "a", "m", "[1m", "0;1", "two words", "line\nbreak", "\t", "é", "👩‍👩‍👧", "日本", "e\u{0301}"]

    static func sequence(using generator: inout Generator) -> String {
        var codes = [Int]()
        for _ in 0..<Int.random(in: 0...3, using: &generator) {
            let bytes = (0..<3).map { _ in Int.random(in: 0...255, using: &generator) }
            switch Int.random(in: 0..<8, using: &generator) {
            case 0: codes += [38, 5, bytes[0]]
            case 1: codes += [48, 5, bytes[0]]
            case 2: codes += [38, 2] + bytes
            case 3: codes += [48, 2] + bytes
            case 4: codes += [bytes[0]]
            case 5: codes += [Int.random(in: 30...49, using: &generator)]
            case 6: codes += [Int.random(in: 90...107, using: &generator)]
            default: codes += [Int.random(in: 0...9, using: &generator)]
            }
        }
        return "\u{001B}[" + codes.map(String.init).joined(separator: ";") + "m"
    }

    static func call(using generator: inout Generator) -> Call {
        let byte = UInt8.random(in: 0...255, using: &generator)
        switch Int.random(in: 0..<8, using: &generator) {
        case 0: return .color(byte)
        case 1: return .background(byte)
        case 2: return .style(byte)
        case 3: return .bit8(byte)
        case 4: return .bit24(byte, .random(in: 0...255, using: &generator), .random(in: 0...255, using: &generator))
        case 5: return .hex(.random(in: 0...0xFF_FFFF, using: &generator))
        case 6:
            return .hsl(
                Double(Int.random(in: 0...360, using: &generator)),
                Double(Int.random(in: 0...100, using: &generator)),
                Double(Int.random(in: 0...100, using: &generator))
            )
        default: return .remove(byte)
        }
    }
}
