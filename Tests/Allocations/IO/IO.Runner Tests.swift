#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IO
    import Testing

    extension Allocations {
        @Test
        func `IO.Runner.init(actor:shutdown:)`() {
            let actor = Backend()
            Self.record("IO.Runner.init(actor:shutdown:)", expected: 0) {
                Benchmark.consume(IO<Int>.Runner(actor: actor, shutdown: {}))
            }
        }

        @Test
        func `IO.init(capabilities:runner:)`() {
            let runner = IO<Int>.Runner(actor: Backend(), shutdown: {})
            Self.record("IO.init(capabilities:runner:)", expected: 0) {
                Benchmark.consume(IO<Int>(capabilities: 1, runner: runner))
            }
        }

        @Test
        func `IO.unownedExecutor`() {
            let io = IO<Int>(capabilities: 1, runner: IO<Int>.Runner(actor: Backend(), shutdown: {}))
            Self.record("IO.unownedExecutor", expected: 0) {
                Benchmark.consume(io.unownedExecutor)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `IO.run(_:)`() async {
            let io = IO<Int>(capabilities: 1, runner: IO<Int>.Runner(actor: Backend(), shutdown: {}))
            await Self.record("IO.run(_:)", expected: 2) {
                Benchmark.consume(await io.run { _ in 1 })
            }
        }
    }

    private actor Backend {}
#endif
