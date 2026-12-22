extension NL.KVKNumber {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalidLength(Int)
        case invalidCharacter
    }
}

extension NL.KVKNumber.Error: Swift.Hashable {}
