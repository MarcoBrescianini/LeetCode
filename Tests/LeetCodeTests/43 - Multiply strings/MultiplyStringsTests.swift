import Testing

@testable import LeetCode

@Suite
struct MultiplyStringsTests {

    let sut = MultiplyStrings()

    @Test
    func anyPerZero() {
        #expect(sut.multiply("0", "1234") == "0")
    }

    @Test
    func zeroPerZero() {
        #expect(sut.multiply("0", "0") == "0")
    }

    @Test
    func onePerZero() {
        #expect(sut.multiply("1", "0") == "0")
    }

    @Test
    func onePerAnything() {
        #expect(sut.multiply("1", "512") == "512")
    }

    @Test
    func twoPerThree() {
        #expect(sut.multiply("2", "3") == "6")
    }

    @Test
    func sameNumberOfDigits() {
        #expect(sut.multiply("123", "456") == "56088")
    }

    @Test
    func differentNumberOfDigits_number1Longer() {
        #expect(sut.multiply("2", "456") == "912")
    }

    @Test
    func differentNumberOfDigits_number2Longer() {
        #expect(sut.multiply("456", "2") == "912")
    }
}
