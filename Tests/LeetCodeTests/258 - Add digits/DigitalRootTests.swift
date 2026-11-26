import Testing
@testable import LeetCode

@Suite
struct DigitalRootTests {

    let sut = DigitalRoot()

    @Test
    func zero() {
        #expect(sut.digitalRoot(0) == 0)
    }

    @Test
    func thirtyEight() {
        #expect(sut.digitalRoot(38) == 2)
    }

    @Test
    func singleDigit() {
        #expect(sut.digitalRoot(9) == 9)
    }

}
