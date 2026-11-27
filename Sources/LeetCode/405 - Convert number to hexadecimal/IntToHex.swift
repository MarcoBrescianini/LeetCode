import Foundation

//Given a 32-bit integer num, return a string representing its hexadecimal representation. For negative integers, two’s complement method is used.
//
//All the letters in the answer string should be lowercase characters, and there should not be any leading zeros in the answer except for the zero itself.
//
//Note: You are not allowed to use any built-in library method to directly solve this problem.
//
//
//
//Example 1:
//
//Input: num = 26
//Output: "1a"
//Example 2:
//
//Input: num = -1
//Output: "ffffffff"
//
//
//Constraints:
//
//-2^31 <= num <= 2^31 - 1

struct IntToHex {

    func toHex(_ num: Int) -> String {
        var hex = ""
        var number = UInt32(truncatingIfNeeded: num)

        repeat {
            let (quotient, reminder) = number.quotientAndRemainder(dividingBy: 16)

            let digit = switch reminder {
                case 10: "a"
                case 11: "b"
                case 12: "c"
                case 13: "d"
                case 14: "e"
                case 15: "f"
                default: String(reminder)
            }
            hex = digit + hex
            number = quotient
        } while number != 0

        return hex
    }
}
