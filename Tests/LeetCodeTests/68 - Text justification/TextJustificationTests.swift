import Testing

@testable import LeetCode

@Suite
struct TextJustificationTests {

    let sut = TextJustification()

    @Test
    func oneLineLeftJustified() {
        #expect(sut.fullJustify(["This", "is", "an"], 16) == [
            "This is an      ",
        ])
    }

    @Test
    func oneWordFillingLine() {
        #expect(sut.fullJustify(["justification..."], 16) == [
            "justification...",
        ])
    }

    @Test
    func threeLinesMiddleOneContainingSeveralWords() {
        #expect(sut.fullJustify(["This", "is", "an", "example", "of", "text", "justification."], 16) == [
            "This    is    an",
            "example  of text",
            "justification.  "
        ])
    }

    @Test
    func threeLinesMiddleOneContainingOneWordLeftJustified() {
        #expect(sut.fullJustify(["What","must","be","acknowledgment","shall","be"], 16) == [
            "What   must   be",
            "acknowledgment  ",
            "shall be        "
        ])
    }

    @Test
    func fourthLinePadsGreedy() {
        #expect(sut.fullJustify(["ask","not","what","your","country","can","do","for","you","ask","what","you","can","do","for","your","country"], 16) == [
            "ask   not   what",
            "your country can",
            "do  for  you ask",
            "what  you can do",
            "for your country"
        ])
    }

    @Test
    func severalLines() {
        #expect(sut.fullJustify(["Science","is","what","we","understand","well","enough","to","explain","to","a","computer.","Art","is","everything","else","we","do"], 20) == [
            "Science  is  what we",
            "understand      well",
            "enough to explain to",
            "a  computer.  Art is",
            "everything  else  we",
            "do                  "
        ])
    }
}
