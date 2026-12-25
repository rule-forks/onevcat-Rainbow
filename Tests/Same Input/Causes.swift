extension Document {
    /// Each accepted difference of the README by what in the input makes it.
    static let causes: [(String, (Document) -> Document)] = [
        (
            "a control sequence that sets no style",
            { document in
                var without = document
                without.parts.removeAll { part in
                    if case .other = part { return true }
                    return false
                }
                return without
            }
        ),
        (
            "an empty parameter",
            { document in
                document.rewriting { introducer, parameters in
                    (introducer, parameters == [""] ? parameters : parameters.map { $0.isEmpty ? "0" : $0 })
                }
            }
        ),
        (
            "the 8-bit introducer",
            { document in document.rewriting { _, parameters in ("\u{001B}[", parameters) } }
        ),
        (
            "a combining mark after a control sequence",
            { document in
                var without = document
                without.parts = without.parts.map { part in
                    guard case .word(let word) = part, let first = word.unicodeScalars.first,
                        first == "\u{0301}" || first == "\u{200D}"
                    else { return part }
                    return .word(String(String.UnicodeScalarView(word.unicodeScalars.dropFirst())))
                }
                return without
            }
        ),
    ]

    func rewriting(_ change: (String, [String]) -> (String, [String])) -> Document {
        var changed = self
        changed.parts = parts.map { part in
            guard case .sequence(let introducer, let parameters) = part else { return part }
            let (newIntroducer, newParameters) = change(introducer, parameters)
            return .sequence(introducer: newIntroducer, parameters: newParameters)
        }
        return changed
    }
}
