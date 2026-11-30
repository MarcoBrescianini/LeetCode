import Testing

@testable import LeetCode

@Suite
struct CountAndSayTests {

    let sut = CountAndSay()

    @Test
    func one() {
        #expect(sut.countAndSay(1) == "1")
    }

    @Test
    func two() {
        #expect(sut.countAndSay(2) == "11")
    }

    @Test
    func three() {
        #expect(sut.countAndSay(3) == "21")
    }

    @Test
    func four() {
        #expect(sut.countAndSay(4) == "1211")
    }

}
