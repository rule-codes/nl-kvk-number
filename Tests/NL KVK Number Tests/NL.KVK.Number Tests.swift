import NL_KVK_Number
import Testing

enum `NL.KVK.Number Tests` {}

extension `NL.KVK.Number Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.KVK.Number Tests`.Test.Unit {

    @Test(arguments: ["69599084", "68750110", "01234567"])
    func `eight digits are accepted`(text: String) throws {
        #expect(try NL.KVK.Number(text).value == text)
    }
}

extension `NL.KVK.Number Tests`.Test.`Edge Case` {

    @Test
    func `seven digits and the twelve-digit vestigingsnummer are refused`() {
        #expect(throws: NL.KVK.Number.Error.invalidLength(7)) {
            try NL.KVK.Number("6959908")
        }
        #expect(throws: NL.KVK.Number.Error.invalidLength(12)) {
            try NL.KVK.Number("000012345678")
        }
    }

    @Test
    func `letters and separators are refused`() {
        #expect(throws: NL.KVK.Number.Error.invalidCharacter) {
            try NL.KVK.Number("KvK69599084")
        }
        #expect(throws: NL.KVK.Number.Error.invalidCharacter) {
            try NL.KVK.Number("6959 9084")
        }
    }

    @Test
    func `text is never cleaned up`() throws {
        #expect(throws: NL.KVK.Number.Error.invalidCharacter) {
            try NL.KVK.Number("6959.9084")
        }
        #expect(throws: NL.KVK.Number.Error.invalidCharacter) {
            try NL.KVK.Number(" 69599084")
        }
        #expect(throws: NL.KVK.Number.Error.invalidLength(7)) {
            try NL.KVK.Number("1234567")
        }
        #expect(try NL.KVK.Number("01234567").value == "01234567")
    }

    @Test
    func `non-ASCII digits are refused`() {
        #expect(throws: NL.KVK.Number.Error.invalidCharacter) {
            try NL.KVK.Number("6959908١")
        }
    }

    @Test
    func `characters are checked before length`() {
        #expect(throws: NL.KVK.Number.Error.invalidCharacter) {
            try NL.KVK.Number("6959 908")
        }
        #expect(throws: NL.KVK.Number.Error.invalidCharacter) {
            try NL.KVK.Number("1.2")
        }
    }
}
