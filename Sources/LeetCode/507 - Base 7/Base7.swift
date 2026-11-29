import Foundation

//504. Base 7
//Easy
//Topics
//premium lock icon
//Companies
//Given an integer num, return a string of its base 7 representation.
//
//
//
//Example 1:
//
//Input: num = 100
//Output: "202"
//Example 2:
//
//Input: num = -7
//Output: "-10"
//
//
//Constraints:
//
//-10^7 <= num <= 10^7

struct Base7 {

    func convert(_ num: Int) -> String {
        var number = num
        var converted = ""

        repeat {
            let (quotient, reminder) = number.quotientAndRemainder(dividingBy: 7)

            converted = String(abs(reminder)) + converted
            number = quotient
        } while number != 0

        return num < 0 ? "-\(converted)" : converted
    }
}
