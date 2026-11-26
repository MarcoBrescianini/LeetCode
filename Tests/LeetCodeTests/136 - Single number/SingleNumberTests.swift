import Testing

@testable import LeetCode

@Suite
struct SingleNumberTests {

    let sut = SingleNumber()

    @Test
    func threePositiveNumbers() {
        #expect(sut.singleNumber([2, 2, 1]) == 1)
    }

    @Test
    func severalPositiveNumbers() {
        #expect(sut.singleNumber([4, 1, 2, 1, 2]) == 4)
    }

    @Test
    func oneValue() {
        #expect(sut.singleNumber([1]) == 1)
    }

    @Test
    func testTwoNegativeOnePositive() {
        #expect(sut.singleNumber([1, -2, -2]) == 1)
    }

    @Test
    func testTwoPositiveOneNegative() {
        #expect(sut.singleNumber([-1, 2, 2]) == -1)
    }

}
