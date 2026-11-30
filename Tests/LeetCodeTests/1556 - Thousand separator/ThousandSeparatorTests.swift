import Testing

@testable import LeetCode

@Suite
struct ThousandSeparatorTests {

    let sut = ThousandSeparator()

    @Test
    func zero() {
        #expect(sut.thousandSeparator(0) == "0")
    }

    @Test
    func four() {
        #expect(sut.thousandSeparator(4) == "4")
    }

    @Test
    func ten() {
        #expect(sut.thousandSeparator(10) == "10")
    }

    @Test
    func hundred() {
        #expect(sut.thousandSeparator(100) == "100")
    }

    @Test
    func belowThousand() {
        #expect(sut.thousandSeparator(987) == "987")
    }

    @Test
    func thousand() {
        #expect(sut.thousandSeparator(1000) == "1.000")
    }

    @Test
    func twoLeadingZeros() {
        #expect(sut.thousandSeparator(1004) == "1.004")
    }

    @Test
    func oneLeadingZero() {
        #expect(sut.thousandSeparator(1044) == "1.044")
    }

    @Test
    func aboveThousand() {
        #expect(sut.thousandSeparator(1234) == "1.234")
    }

    @Test
    func oneLeadingAndOneTrailingZero() {
        #expect(sut.thousandSeparator(51040) == "51.040")
    }

    @Test
    func million() {
        #expect(sut.thousandSeparator(1000000) == "1.000.000")
    }

    @Test
    func belowMillion() {
        #expect(sut.thousandSeparator(987000) == "987.000")
    }

    @Test
    func billion() {
        #expect(sut.thousandSeparator(1_000_000_000) == "1.000.000.000")
    }

}
