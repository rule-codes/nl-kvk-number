extension NL.KVK.Number {
    public init(_ text: some StringProtocol) throws(NL.KVK.Number.Error) {
        let bytes = text.utf8
        guard bytes.allSatisfy((UInt8(ascii: "0")...UInt8(ascii: "9")).contains) else {
            throw .invalidCharacter
        }
        guard bytes.count == 8 else {
            throw .invalidLength(bytes.count)
        }
        self.value = String(text)
    }
}

extension NL.KVK.Number: CustomStringConvertible {
    public var description: String { value }
}
