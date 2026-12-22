import NL_KVK_Number
import Testing

enum `NL.KVKNumber Tests` {}

extension `NL.KVKNumber Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.KVKNumber Tests`.Test.Unit {

    @Test(arguments: ["69599084", "68750110", "01234567"])
    func `eight digits are accepted`(text: String) throws {
        #expect(try NL.KVKNumber(text).value == text)
    }

    @Test(arguments: ["69599084", "01234567"])
    func `the description is the number itself, which reads back`(text: String) throws {
        let value = try NL.KVKNumber(text)
        #expect(String(describing: value) == text)
        #expect(try NL.KVKNumber(String(describing: value)) == value)
    }
}

extension `NL.KVKNumber Tests`.Test.`Edge Case` {

    @Test
    func `seven digits and the twelve-digit vestigingsnummer are refused`() {
        #expect(throws: NL.KVKNumber.Error.invalidLength(7)) {
            try NL.KVKNumber("6959908")
        }
        #expect(throws: NL.KVKNumber.Error.invalidLength(12)) {
            try NL.KVKNumber("000012345678")
        }
    }

    @Test
    func `letters and separators are refused`() {
        #expect(throws: NL.KVKNumber.Error.invalidCharacter) {
            try NL.KVKNumber("KvK69599084")
        }
        #expect(throws: NL.KVKNumber.Error.invalidCharacter) {
            try NL.KVKNumber("6959 9084")
        }
    }

    @Test
    func `text is never cleaned up`() throws {
        #expect(throws: NL.KVKNumber.Error.invalidCharacter) {
            try NL.KVKNumber("6959.9084")
        }
        #expect(throws: NL.KVKNumber.Error.invalidCharacter) {
            try NL.KVKNumber(" 69599084")
        }
        #expect(throws: NL.KVKNumber.Error.invalidLength(7)) {
            try NL.KVKNumber("1234567")
        }
        #expect(try NL.KVKNumber("01234567").value == "01234567")
    }

    @Test
    func `non-ASCII digits are refused`() {
        #expect(throws: NL.KVKNumber.Error.invalidCharacter) {
            try NL.KVKNumber("6959908١")
        }
    }

    @Test
    func `characters are checked before length`() {
        #expect(throws: NL.KVKNumber.Error.invalidCharacter) {
            try NL.KVKNumber("6959 908")
        }
        #expect(throws: NL.KVKNumber.Error.invalidCharacter) {
            try NL.KVKNumber("1.2")
        }
    }
}
