import Testing

@testable import LeetCode

@Suite
struct IntToHexTests {

    let sut = IntToHex()

    @Test
    func zero() {
        #expect(sut.toHex(0) == "0")
    }

    @Test
    func one() {
        #expect(sut.toHex(1) == "1")
    }

    @Test
    func ten() {
        #expect(sut.toHex(10) == "a")
    }

    @Test
    func eleven() {
        #expect(sut.toHex(11) == "b")
    }

    @Test
    func twelve() {
        #expect(sut.toHex(12) == "c")
    }

    @Test
    func thirteen() {
        #expect(sut.toHex(13) == "d")
    }

    @Test
    func fourteen() {
        #expect(sut.toHex(14) == "e")
    }

    @Test
    func fifteen() {
        #expect(sut.toHex(15) == "f")
    }

    @Test
    func sixteen() {
        #expect(sut.toHex(16) == "10")
    }

    @Test
    func twentysix() {
        #expect(sut.toHex(26) == "1a")
    }

    @Test
    func minusOne() {
        #expect(sut.toHex(-1) == "ffffffff")
    }

    @Test
    func maxValue() {
        #expect(sut.toHex(Int(Int32.max)) == "7fffffff")
    }

    @Test
    func minValue() {
        #expect(sut.toHex(Int(Int32.min)) == "80000000")
    }

}
