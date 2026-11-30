import Testing

@testable import LeetCode

@Suite
struct ValidIPAddressTests {

    private let IPv4 = "IPv4"
    private let IPv6 = "IPv6"
    private let neither = "Neither"

    let sut = ValidIPAddress()

    @Test
    func validIPv4() {
        #expect(sut.validIPAddress("172.16.254.1") == IPv4)
    }

    @Test
    func validIPv4_havingZeroAsLastValue() {
        #expect(sut.validIPAddress("192.168.1.0") == IPv4)
    }

    @Test
    func invalidIPv4_negativeNumber() {
        #expect(sut.validIPAddress("-1.255.255.255") == neither)
    }

    @Test
    func invalidIPv4_invalidDelimiter() {
        #expect(sut.validIPAddress("192.168@1.1") == neither)
    }

    @Test
    func invalidIPv4()  {
        #expect(sut.validIPAddress("256.256.256.256") == neither)
    }

    @Test
    func invalidIPv4_leadingZero() {
        #expect(sut.validIPAddress("192.168.01.1") == neither)
    }

    @Test
    func invalidIPv4_tralingZero() {
        #expect(sut.validIPAddress("192.168.1.00") == neither)
    }

    @Test
    func invalidIPv4_invalidChar() {
        #expect(sut.validIPAddress("192.168.1.a") == neither)
    }

    @Test
    func invalidIPv4_tooFewBlocks() {
        #expect(sut.validIPAddress("192.168.1") == neither)
    }

    @Test
    func validIPv6() {
        #expect(sut.validIPAddress("2001:0db8:85a3:0:0:8A2E:0370:7334") == IPv6)
    }

    @Test
    func validIPv6_leadingZeros() {
        #expect(sut.validIPAddress("2001:0db8:85a3:0000:0000:8a2e:0370:7334") == IPv6)
    }

    @Test
    func validIPv6_oneZero() {
        #expect(sut.validIPAddress("2001:db8:85a3:0:0:8A2E:0370:7334") == IPv6)
    }

    @Test
    func invalidIPv6_invalidChar() {
        #expect(sut.validIPAddress("2001:0db8:85a3::8A2E:037j:7334") == neither)
    }

    @Test
    func invalidIPv6_blockLengthIsZero() {
        #expect(sut.validIPAddress("2001:db8:85a3:0::8a2E:0370:7334") == neither)
    }

    @Test
    func invalidIPv6_tooManyChars() {
        #expect(sut.validIPAddress("02001:0db8:85a3:0000:0000:8a2e:0370:7334") == neither)
    }

    @Test
    func invalidIPv6_tooFewBlocks() {
        #expect(sut.validIPAddress("0db8:85a3:0000:0000:8a2e:0370:7334") == neither)
    }
}
