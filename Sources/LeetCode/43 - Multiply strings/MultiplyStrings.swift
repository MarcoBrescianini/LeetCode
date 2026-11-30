import Foundation

//Given two non-negative integers num1 and num2 represented as strings, return the product of num1 and num2, also represented as a string.
//
//Note: You must not use any built-in BigInteger library or convert the inputs to integer directly.
//
//
//
//Example 1:
//
//Input: num1 = "2", num2 = "3"
//Output: "6"
//Example 2:
//
//Input: num1 = "123", num2 = "456"
//Output: "56088"
//
//
//Constraints:
//
//1 <= num1.length, num2.length <= 200
//num1 and num2 consist of digits only.
//Both num1 and num2 do not contain any leading zero, except the number 0 itself.

struct MultiplyStrings {

    func multiply(_ num1: String, _ num2: String) -> String {
        guard num1 != "0", num2 != "0" else { return "0" }

        let digits1 = Array(num1.utf8)
        let digits2 = Array(num2.utf8)
        let zeroAscii = UInt8(ascii: "0")

        let m = digits1.count
        let n = digits2.count
        var products = Array(repeating: 0, count: m + n)

        for i in stride(from: m - 1, through: 0, by: -1) {
            for j in stride(from: n - 1, through: 0, by: -1) {
                let product = Int(digits1[i] - zeroAscii) * Int(digits2[j] - zeroAscii)

                let p1 = i + j
                let p2 = i + j + 1

                let total = product + products[p2]
                products[p2] = total % 10
                products[p1] += total / 10
            }
        }

        var result = ""
        for digit in products {
            if !(result.isEmpty && digit == 0) {
                result.append(String(digit))
            }
        }

        return result.isEmpty ? "0" : result
    }
}
