extension NL.KVK.Number {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalidLength(Int)
        case invalidCharacter
    }
}
