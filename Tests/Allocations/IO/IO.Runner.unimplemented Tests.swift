#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IO_Test_Support
    import Testing

    extension Allocations {
        @Test
        func `IO.Runner.unimplemented`() {
            Self.record("IO.Runner.unimplemented", expected: 0) {
                Benchmark.consume(IO<Int>.Runner.unimplemented)
            }
        }

        @Test
        func `IO.init(capabilities:)`() {
            Self.record("IO.init(capabilities:)", expected: 0) {
                Benchmark.consume(IO<Int>(capabilities: 1))
            }
        }
    }
#endif
