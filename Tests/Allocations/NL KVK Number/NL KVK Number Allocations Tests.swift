#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import NL_KVK_Number
    import Testing

    extension Allocations {
        @Test
        func `NL.KVKNumber.init(_:)`() {
            Self.record("NL.KVKNumber.init(_:)", expected: 0) {
                do { Benchmark.consume(try NL.KVKNumber("69599084")) } catch {}
            }
        }

        @Test
        func `NL.KVKNumber.description`() throws {
            let number = try NL.KVKNumber("69599084")
            Self.record("NL.KVKNumber.description", expected: 0) { Benchmark.consume(number.description) }
        }
    }
#endif
