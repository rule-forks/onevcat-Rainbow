import Rainbow

Same(
    make: Document.init,
    show: { document in String(reflecting: document.text) + " \(document.calls)" },
    causes: Document.causes,
    operations: [
        ("read a styled string", { Reading.parts($0.text) }),
        ("style a string", { Styling.steps($0) }),
        ("take styles away", { Styling.removals($0.text) }),
        ("write an entry", { Writing.entry($0) }),
    ]
).run()
