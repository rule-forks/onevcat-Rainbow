import Testing

@Suite
struct `Comparison Tests` {
    @Test
    func `the fork gives what the original gives, from seed 422`() {
        var generator = `Seeded Input`.Generator(state: 422)
        var styled = 0
        for _ in 0..<4_000 {
            let input = `Seeded Input`(using: &generator)
            let fork = input.fork()
            #expect(fork == input.original(), "\(input)")
            if fork.contains(where: { $0.contains("\u{001B}[") }) { styled += 1 }
        }
        #expect(styled > 3_000)
    }
}
