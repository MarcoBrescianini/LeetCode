import Testing

@testable import LeetCode

@Suite
struct Base7Tests {

    let sut = Base7()

    @Test
    func zero() {
        #expect(sut.convert(0) == "0")
    }

    @Test
    func one() {
        #expect(sut.convert(1) == "1")
    }

    @Test
    func four() {
        #expect(sut.convert(4) == "4")
    }

    @Test
    func six() {
        #expect(sut.convert(6) == "6")
    }

    @Test
    func seven() {
        #expect(sut.convert(7) == "10")
    }

    @Test
    func oneHundred() {
        #expect(sut.convert(100) == "202")
    }

    @Test
    func minusOne() {
        #expect(sut.convert(-1) == "-1")
    }

    @Test
    func minusSeven() {
        #expect(sut.convert(-7) == "-10")
    }

    @Test
    func minusEight() {
        #expect(sut.convert(-8) == "-11")
    }

}
