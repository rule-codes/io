#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IO
    import Testing

    extension Allocations {
        @Test
        func `IO.Runner.init(executor:shutdown:)`() {
            Self.record("IO.Runner.init(executor:shutdown:)", expected: 0) {
                Benchmark.consume(IO<Int>.Runner(executor: { MainActor.sharedUnownedExecutor }, shutdown: {}))
            }
        }

        @Test
        func `IO.init(capabilities:runner:)`() {
            let runner = IO<Int>.Runner(executor: { MainActor.sharedUnownedExecutor }, shutdown: {})
            Self.record("IO.init(capabilities:runner:)", expected: 0) {
                Benchmark.consume(IO<Int>(capabilities: 1, runner: runner))
            }
        }
    }
#endif
