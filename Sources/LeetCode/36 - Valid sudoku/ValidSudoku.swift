import Foundation

//Determine if a 9 x 9 Sudoku board is valid. Only the filled cells need to be validated according to the following rules:
//
//Each row must contain the digits 1-9 without repetition.
//Each column must contain the digits 1-9 without repetition.
//Each of the nine 3 x 3 sub-boxes of the grid must contain the digits 1-9 without repetition.
//Note:
//
//A Sudoku board (partially filled) could be valid but is not necessarily solvable.
//Only the filled cells need to be validated according to the mentioned rules.
//
//
//Example 1:
//
//
//Input: board =
//[["5","3",".",".","7",".",".",".","."]
//,["6",".",".","1","9","5",".",".","."]
//,[".","9","8",".",".",".",".","6","."]
//,["8",".",".",".","6",".",".",".","3"]
//,["4",".",".","8",".","3",".",".","1"]
//,["7",".",".",".","2",".",".",".","6"]
//,[".","6",".",".",".",".","2","8","."]
//,[".",".",".","4","1","9",".",".","5"]
//,[".",".",".",".","8",".",".","7","9"]]
//Output: true
//Example 2:
//
//Input: board =
//[["8","3",".",".","7",".",".",".","."]
//,["6",".",".","1","9","5",".",".","."]
//,[".","9","8",".",".",".",".","6","."]
//,["8",".",".",".","6",".",".",".","3"]
//,["4",".",".","8",".","3",".",".","1"]
//,["7",".",".",".","2",".",".",".","6"]
//,[".","6",".",".",".",".","2","8","."]
//,[".",".",".","4","1","9",".",".","5"]
//,[".",".",".",".","8",".",".","7","9"]]
//Output: false
//Explanation: Same as Example 1, except with the 5 in the top left corner being modified to 8. Since there are two 8's in the top left 3x3 sub-box, it is invalid.
//
//
//Constraints:
//
//board.length == 9
//board[i].length == 9
//board[i][j] is a digit 1-9 or '.'.

struct ValidSudoku {

    func isValid(_ board: [[Character]]) -> Bool {
        var rowsSet = Array(repeating: 0, count: 9)
        var columnsSet = Array(repeating: 0, count: 9)
        var blocks = Array(repeating: 0, count: 9)

        for row in 0 ..< 9 {
            for column in 0 ..< 9 {
                let char = board[row][column]

                guard ("1" ... "9").contains(char) else { continue }

                let digit = Int(String(char))!
                let hash = (1 << digit)

                guard rowsSet[row] & hash == 0 else { return false }

                rowsSet[row] |= hash

                guard columnsSet[column] & hash == 0 else { return false }

                columnsSet[column] |= hash

                let blockIndex = 3 * (row / 3) + column / 3

                guard blocks[blockIndex] & hash == 0 else { return false }

                blocks[blockIndex] |= hash
            }
        }

        return true
    }
}
