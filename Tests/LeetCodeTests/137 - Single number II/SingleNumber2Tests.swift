import Testing

@testable import LeetCode

@Suite
struct SingleNumber2Tests {

    let sut = SingleNumber2()

    @Test
    func example1() {
        #expect(sut.singleNumber([2, 2, 3, 2]) == 3)
    }

    @Test
    func example2() {
        #expect(sut.singleNumber([0,1,0,1,0,1,99]) == 99)
    }

}
