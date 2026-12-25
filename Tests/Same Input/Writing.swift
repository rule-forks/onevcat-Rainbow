import Rainbow

/// What each side writes for an entry, also with color off and without a terminal.
enum Writing {
    static func entry(_ document: Document) -> String {
        var segments = Rainbow.extractEntry(for: document.text).segments
        for (index, call) in document.calls.enumerated() {
            let word = Document.words[index % Document.words.count]
            segments += Rainbow.extractEntry(for: Styling.apply(call, to: word)).segments
        }
        let entry = Rainbow.Entry(segments: segments)
        var results: [String] = []
        for (enabled, target) in [(true, OutputTarget.console), (true, .unknown), (false, .console)] {
            Rainbow.enabled = enabled
            Rainbow.outputTarget = target
            results.append(String(reflecting: Rainbow.generateString(for: entry)))
        }
        Rainbow.enabled = true
        Rainbow.outputTarget = .console
        return results.joined(separator: "\n")
    }
}
