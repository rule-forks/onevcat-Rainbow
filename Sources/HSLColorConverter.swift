internal import IEC
internal import IEC_61966_2
internal import IEC_61966_2_1

public typealias HSL = (hue: Double, saturation: Double, lightness: Double)

struct HSLColorConverter {

    let hsl: HSL

    init(hue: Double, saturation: Double, lightness: Double) {
        let normalizedHue = hue.truncatingRemainder(dividingBy: 360)
        let h = normalizedHue < 0 ? normalizedHue + 360 : normalizedHue

        let s = min(max(saturation, 0), 100)
        let l = min(max(lightness, 0), 100)

        self.hsl = HSL(hue: h, saturation: s, lightness: l)
    }

    init(hsl: HSL) {
        self.init(hue: hsl.hue, saturation: hsl.saturation, lightness: hsl.lightness)
    }
}

extension HSLColorConverter {

    func toRGB() -> RGB {
        let color = IEC.`61966`.`2`.`1`.SRGB(h: hsl.hue, s: hsl.saturation / 100, l: hsl.lightness / 100)
        return (UInt8(color.r255), UInt8(color.g255), UInt8(color.b255))
    }
}
