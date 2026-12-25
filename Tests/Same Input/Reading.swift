import Rainbow

/// What each side reads from a string.
enum Reading {
    static func segments(_ entry: Rainbow.Entry) -> String {
        entry.segments
            .map { segment in
                let styles = segment.styles.map { "\($0.map(\.rawValue))" } ?? "none"
                let color = segment.color.map { "\($0.value)" } ?? "none"
                let background = segment.backgroundColor.map { "\($0.value)" } ?? "none"
                return "\(String(reflecting: segment.text)) \(color) \(background) \(styles) \(segment.isPlain)"
            }
            .joined(separator: "\n")
    }

    static func parts(_ text: String) -> String {
        let entry = Rainbow.extractEntry(for: text)
        return "\(segments(entry))\nraw \(String(reflecting: text.raw))\nplain \(String(reflecting: entry.plainText))"
    }
}
