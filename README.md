# onevcat-Rainbow

Building this package gives a work under the AGPL 3.0 (`LICENSE`) or under rule.codes' commercial licence, sold at https://rule.codes.

A fork of `onevcat/Rainbow`. Not affiliated with `onevcat`.

The API of Wei Wang's [Rainbow](https://github.com/onevcat/Rainbow) 4.2.2, over rule.codes: text colours, background colours and styles for the output of a command line program.

Code that is written against the original builds against this package when its manifest changes the lines below. The module is still `Rainbow`. The original's own tests are here unchanged, and all but one pass; the one is named below. A test of this fork's own gives the original's sources and this package the same 4,000 random inputs from a stated seed, and compares what comes out.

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

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for Linux and for macOS, iOS, tvOS, watchOS and visionOS 27. The original has no dependencies; this package brings rule.codes' packages into the build.

The original's demonstration program `RainbowPlayground`, its Xcode project and its CocoaPods file are not here.

No rule.codes package depends on this one.

## What differs from Rainbow 4.2.2

- test `RainbowTests.RainbowTests.testExtractModesNotMatch`: the original takes every control sequence for a style and drops what follows it, up to the next letter m, and it drops an escape character that starts no sequence. So a line that erases itself or holds a link loses text when it is styled again. ECMA-48 says where a control sequence ends, and this package follows it: a sequence that sets no style stays in the text, and so does an unfinished one. It also reads the 8-bit form of a sequence, and an empty parameter as 0, as that standard does.

## License

This package's own code is under AGPL 3.0 only, in `LICENSE`. rule.codes sells a commercial licence for it at https://rule.codes. The names, the tests and the code marked above as the original's are Wei Wang's, under the MIT licence in `LICENSE-MIT`. Each file that comes from the original keeps its header.
