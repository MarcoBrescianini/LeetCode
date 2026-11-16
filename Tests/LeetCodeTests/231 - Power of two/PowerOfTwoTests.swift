import Testing

@testable import LeetCode

@Suite
struct PowerOfTwoTests {

    let instance = PowerOfTwo()

    @Test
    func one() {
        #expect(instance.isPowerOfTwo(1))
    }

    @Test
    func two() {
        #expect(instance.isPowerOfTwo(2))
    }

    @Test
    func three() {
        #expect(!instance.isPowerOfTwo(3))
    }

    @Test
    func four() {
        #expect(instance.isPowerOfTwo(4))
    }

    @Test
    func five() {
        #expect(!instance.isPowerOfTwo(5))
    }

    @Test
    func six() {
        #expect(!instance.isPowerOfTwo(6))
    }

    @Test
    func sixteen() {
        #expect(instance.isPowerOfTwo(16))
    }

    @Test
    func minusFour() {
        #expect(!instance.isPowerOfTwo(-4))
    }

    @Test
    func zero() {
        #expect(!instance.isPowerOfTwo(0))
    }

    @Test
    func upperBound() {
        #expect(!instance.isPowerOfTwo(Int(Int32.max)))
    }

    @Test
    func lowerBound() {
        #expect(!instance.isPowerOfTwo(Int(Int32.min)))
    }
}
