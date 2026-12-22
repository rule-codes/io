import IO_Test_Support
import Testing

@Suite
private struct `Runner Tests` {
    @Suite struct `Unit` {}
    @Suite struct `Edge Case` {}
    @Suite struct `Integration` {}
    @Suite(.serialized) struct `Performance` {}
}

private actor Counter {
    var value: Int = 0
}

extension Counter {
    func increment() { value += 1 }
}

private actor Backend {
    var lent: Int = 0
}

extension Backend {
    func lend() { lent += 1 }
}

private actor Service {
    private let io: IO<Backend>

    init(io: IO<Backend>) {
        self.io = io
    }

    nonisolated var unownedExecutor: UnownedSerialExecutor {
        unsafe io.unownedExecutor
    }
}

extension Service {
    func lendOnBackend() -> Int {
        io.capabilities.assumeIsolated { backend in
            backend.lend()
            return backend.lent
        }
    }
}

extension `Runner Tests`.Unit {

    @Test(.timeLimit(.minutes(1)))
    func `An actor given the unowned executor of IO runs on the backend`() async {
        let backend = Backend()
        let io = IO<Backend>(capabilities: backend, runner: IO<Backend>.Runner(actor: backend, shutdown: {}))

        #expect(await Service(io: io).lendOnBackend() == 1)
    }

    @Test(.timeLimit(.minutes(1)))
    func `Runner stores the backend actor and the shutdown closure`() async {
        let counter = Counter()
        let backend = Backend()

        let runner = IO<Int>.Runner(
            actor: backend,
            shutdown: {
                await counter.increment()
            }
        )

        #expect(runner.actor === backend)
        await runner.shutdown()
        await #expect(counter.value == 1)
    }

    @Test(.timeLimit(.minutes(1)))
    func `run lends the backend actor to the body`() async {
        let backend = Backend()
        let io = IO<Int>(capabilities: 0, runner: IO<Int>.Runner(actor: backend, shutdown: {}))

        let isolatedToBackend = await io.run { (actor: isolated any Actor) -> Bool in
            actor === backend
        }

        #expect(isolatedToBackend)
    }
}

extension `Runner Tests`.Unit {

    @Test(.timeLimit(.minutes(1)))
    func `IO never shuts its runner down itself`() async {
        let counter = Counter()
        let backend = Backend()
        let io = IO<@Sendable () async -> Int>(
            capabilities: { 7 },
            runner: IO<@Sendable () async -> Int>.Runner(actor: backend, shutdown: { await counter.increment() })
        )

        #expect(await io.capabilities() == 7)
        #expect(await io.run { (_: isolated any Actor) in 1 } == 1)
        await #expect(counter.value == 0)
    }

    #if os(macOS) || os(Linux) || os(Windows)
        @Test(.timeLimit(.minutes(1)))
        func `The unimplemented runner traps when it is shut down`() async {
            await #expect(processExitsWith: .failure) {
                await IO<Int>.Runner.unimplemented.shutdown()
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `The unimplemented runner traps when its actor is used`() async {
            await #expect(processExitsWith: .failure) {
                let io = IO<Int>(capabilities: 0, runner: .unimplemented)
                _ = await io.run { (_: isolated any Actor) in 0 }
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `The one-argument initializer installs the unimplemented runner`() async {
            await #expect(processExitsWith: .failure) {
                await IO<Int>(capabilities: 0).runner.shutdown()
            }
        }
    #endif
}
