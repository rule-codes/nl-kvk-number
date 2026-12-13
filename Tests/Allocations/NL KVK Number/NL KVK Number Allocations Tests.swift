#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import NL_KVK_Number
    import Testing

    extension Allocations {
        @Test
        func `NL.KVK.Number.init(_:)`() {
            Self.record("NL.KVK.Number.init(_:)", expected: 0) {
                do { Benchmark.consume(try NL.KVK.Number("69599084")) } catch {}
            }
        }

        @Test
        func `NL.KVK.Number.description`() throws {
            let number = try NL.KVK.Number("69599084")
            Self.record("NL.KVK.Number.description", expected: 0) { Benchmark.consume(number.description) }
        }
    }
#endif
