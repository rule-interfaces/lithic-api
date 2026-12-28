extension Lithic.Failure {
    static func redacting(_ text: String) -> String {
        var result = ""
        var run = ""
        var digits = 0
        var separator: Character?
        func flush() {
            result += digits >= 13 ? "hidden" : run
            run = ""
            digits = 0
        }
        for character in text {
            if character.isASCII, character.isNumber {
                if let held = separator {
                    run.append(held)
                    separator = nil
                }
                run.append(character)
                digits += 1
            } else if digits > 0, separator == nil, character == " " || character == "-" {
                separator = character
            } else {
                flush()
                if let held = separator {
                    result.append(held)
                    separator = nil
                }
                result.append(character)
            }
        }
        flush()
        if let held = separator { result.append(held) }
        return result
    }
}
