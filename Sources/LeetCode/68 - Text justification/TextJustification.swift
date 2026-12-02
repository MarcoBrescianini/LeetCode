import Foundation

//Given an array of strings words and a width maxWidth, format the text such that each line has exactly maxWidth characters and is fully (left and right) justified.
//
//You should pack your words in a greedy approach; that is, pack as many words as you can in each line. Pad extra spaces ' ' when necessary so that each line has exactly maxWidth characters.
//
//Extra spaces between words should be distributed as evenly as possible. If the number of spaces on a line does not divide evenly between words, the empty slots on the left will be assigned more spaces than the slots on the right.
//
//For the last line of text, it should be left-justified, and no extra space is inserted between words.
//
//Note:
//
//A word is defined as a character sequence consisting of non-space characters only.
//Each word's length is guaranteed to be greater than 0 and not exceed maxWidth.
//The input array words contains at least one word.
//
//
//Example 1:
//
//Input: words = ["This", "is", "an", "example", "of", "text", "justification."], maxWidth = 16
//Output:
//[
//   "This    is    an",
//   "example  of text",
//   "justification.  "
//]
//Example 2:
//
//Input: words = ["What","must","be","acknowledgment","shall","be"], maxWidth = 16
//Output:
//[
//  "What   must   be",
//  "acknowledgment  ",
//  "shall be        "
//]
//Explanation: Note that the last line is "shall be    " instead of "shall     be", because the last line must be left-justified instead of fully-justified.
//Note that the second line is also left-justified because it contains only one word.
//Example 3:
//
//Input: words = ["Science","is","what","we","understand","well","enough","to","explain","to","a","computer.","Art","is","everything","else","we","do"], maxWidth = 20
//Output:
//[
//  "Science  is  what we",
//  "understand      well",
//  "enough to explain to",
//  "a  computer.  Art is",
//  "everything  else  we",
//  "do                  "
//]
//
//
//Constraints:
//
//1 <= words.length <= 300
//1 <= words[i].length <= 20
//words[i] consists of only English letters and symbols.
//1 <= maxWidth <= 100
//words[i].length <= maxWidth


struct TextJustification {

    func fullJustify(_ words: [String], _ maxWidth: Int) -> [String] {
        var lines = [String]()
        var wordIndex = 0

        while wordIndex < words.endIndex {
            var lastWordInLineIndex = wordIndex
            var wordsWidth = words[wordIndex].count
            var minLineWidth = wordsWidth

            for nextIndex in ((wordIndex + 1) ..< words.endIndex) {
                let newLineWidth = minLineWidth + words[nextIndex].count + 1

                guard newLineWidth <= maxWidth else { break }

                lastWordInLineIndex = nextIndex
                wordsWidth += words[nextIndex].count
                minLineWidth += words[nextIndex].count + 1
            }

            let lineWords = words[wordIndex ... lastWordInLineIndex]

            if lineWords.count == 1 || lastWordInLineIndex == words.endIndex - 1 {
                lines.append(lineWords.joined(separator: " ")
                                      .padding(toLength: maxWidth, withPad: " ", startingAt: 0))
            } else {
                let totalPads = maxWidth - wordsWidth
                var remainingPads = totalPads
                var padSlots = lineWords.count - 1

                var line = ""
                for (index, word) in lineWords.enumerated() {
                    if index == lineWords.count - 1 {
                        line += word
                    } else {
                        let pads = Int(ceil(Double(remainingPads) / Double(padSlots)))
                        line += word + String(repeating: " ", count: pads)
                        padSlots -= 1
                        remainingPads -= pads
                    }
                }
                lines.append(line)
            }

            wordIndex = lastWordInLineIndex + 1
        }

        return lines
    }
}
