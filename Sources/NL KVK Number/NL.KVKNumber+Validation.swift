extension NL.KVKNumber {
    public init(_ text: some StringProtocol) throws(NL.KVKNumber.Error) {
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

extension NL.KVKNumber: CustomStringConvertible {
    public var description: String { value }
}
