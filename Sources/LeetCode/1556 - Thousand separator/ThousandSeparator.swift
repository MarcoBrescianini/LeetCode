import Foundation

//Given an integer n, add a dot (".") as the thousands separator and return it in string format.
//
//
//
//Example 1:
//
//Input: n = 987
//Output: "987"
//Example 2:
//
//Input: n = 1234
//Output: "1.234"
//
//
//Constraints:
//
//0 <= n <= 2^31 - 1
// Hint 1:
// Scan from the back of the integer and use dots to connect blocks with length 3 except the last block.

struct ThousandSeparator {

    func thousandSeparator(_ n: Int) -> String {
        var number = n
        var string = ""

        repeat {
            let (quotient, reminder) = number.quotientAndRemainder(dividingBy: 1000)

            var block = String(reminder)

            if quotient > 0, block.count % 3 != 0 {
                let pads = 3 - block.count

                block = String(repeating: "0", count: pads) + block
            }

            string = block + string

            if quotient > 0 {
                string = "." + string
            }

            number = quotient
        } while number != 0

        return string
    }
}
