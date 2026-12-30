# onevcat-Rainbow

A fork of [onevcat/Rainbow](https://github.com/onevcat/Rainbow) 4.2.2: its API over rule.codes' packages. Not affiliated with onevcat.

The original is the work of onevcat, under the MIT licence, and is available at the link above. Its code in this fork keeps that licence and its notice (`LICENSE-MIT`). rule.codes' own code is under the AGPL 3.0 only, so the package as a whole is under the AGPL 3.0 (`LICENSE`), or under the [commercial licence](https://rule.codes/licence), which is not on sale yet.

The API of Wei Wang's [Rainbow](https://github.com/onevcat/Rainbow) 4.2.2, over rule.codes: text colours, background colours and styles for the output of a command line program.

Code that is written against the original builds against this package when its manifest changes the lines below. The module is still `Rainbow`. The original's own tests are here unchanged, and all but one pass; the one is named below. A test of this fork's own, `Tests/Same Input`, gives the original 4.2.2 and this package the same inputs from a stated seed (`rule codes fork input`), and compares what comes out.

| The original's name | What gives it here |
|---|---|
| Reading a styled string: `extractEntry`, `raw`, and each member that adds to or removes from a string's styles | `ECMA.48.SGR.Selection` of rule.codes' [ecma-48](https://github.com/rule-codes/ecma-48) finds the sequences. Which segments and styles they give is the original's code |
| Writing a styled string: `generateString`, `build` | The sequences of [ecma-48](https://github.com/rule-codes/ecma-48), with the codes in the original's order |
| `hsl`, `onHsl` | `SRGB` of rule.codes' [iec-61966-2-1](https://github.com/rule-codes/iec-61966-2-1) |
| `Rainbow.outputTarget`: whether the output is a terminal | `Terminal.Stream` of rule.codes' [terminal](https://github.com/rule-codes/terminal), with [iso-9945](https://github.com/rule-codes/iso-9945) or, on Windows, [microsoft-windows-32](https://github.com/rule-codes/microsoft-windows-32) |
| The names of colours and styles, hexadecimal colours, the 8-bit approximation, `StyledStringBuilder`, the conditional members, `NO_COLOR` and `FORCE_COLOR` | The original's code: its own names and choices |

```swift
// The original
.package(url: "https://github.com/onevcat/Rainbow", .upToNextMajor(from: "4.0.0"))
.product(name: "Rainbow", package: "Rainbow")

// This fork
.package(url: "https://github.com/rule-forks/onevcat-Rainbow", branch: "main")
.product(name: "Rainbow", package: "onevcat-Rainbow")
```

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, so the `package:` name changes in every product the manifest takes from it. A target that takes the original by the name `"Rainbow"` alone also changes to `.product(…)` as above: SwiftPM accepts the short name only where the package has the product's name.

Where another dependency still takes the original, the root package also sets a mirror, with the original's URL exactly as that dependency writes it, with or without `.git`:

```sh
swift package config set-mirror --original https://github.com/onevcat/Rainbow --mirror https://github.com/rule-forks/onevcat-Rainbow
```

This works for a dependency that writes `.product(name: "Rainbow", package: "Rainbow")`. It does not work for one that writes `"Rainbow"` alone, because SwiftPM then finds no package of that name; that dependency must change its manifest first. Without a mirror SwiftPM refuses two packages with the same module.

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for Linux and for macOS, iOS, tvOS, watchOS and visionOS 27. The original has no dependencies; this package brings rule.codes' packages into the build.

The original's demonstration program `RainbowPlayground`, its Xcode project and its CocoaPods file are not here.

No rule.codes package depends on this one.

## What differs from Rainbow 4.2.2

- test `RainbowTests.RainbowTests.testExtractModesNotMatch`: the original takes every control sequence for a style and drops what follows it, up to the next letter m, and it drops an escape character that starts no sequence. So a line that erases itself or holds a link loses text when it is styled again. ECMA-48 says where a control sequence ends, and this package follows it: a sequence that sets no style stays in the text, and so does an unfinished one. It also reads the 8-bit form of a sequence, and an empty parameter as 0, as that standard does.
- input `a control sequence that sets no style`: the original reads every escape sequence as a style and drops text up to the next letter m, or drops an escape character that starts none; ECMA-48 says where each control sequence ends, and this package keeps what sets no style.
- input `an empty parameter`: ECMA-48 (5.4.2) reads an empty parameter as its default, which is 0 for a style; the original drops every parameter from there on.
- input `the 8-bit introducer`: ECMA-48 gives the control sequence introducer as one code point too, U+009B; the original takes it for text.
- input `a combining mark after a control sequence`: the final byte m ends a control sequence in ECMA-48; the original compares whole characters, so a combining mark after the m hides the end of the sequence and it drops the text that follows.

## Notice

The names, the tests and the code marked above as the original's are Wei Wang's, under the MIT licence in `LICENSE-MIT`. Each file that comes from the original keeps its header.

## License

- rule.codes' own code: the AGPL 3.0 only (`LICENSE`), or the [commercial licence](https://rule.codes/licence), which is not on sale yet.
- The original's code: the MIT licence (`LICENSE-MIT`).
