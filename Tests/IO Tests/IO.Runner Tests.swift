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

extension `Runner Tests`.Unit {

    @Test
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

    @Test
    func `run lends the backend actor to the body`() async {
        let backend = Backend()
        let io = IO<Int>(capabilities: 0, runner: IO<Int>.Runner(actor: backend, shutdown: {}))

        let isolatedToBackend = await io.run { (actor: isolated any Actor) -> Bool in
            actor === backend
        }

        #expect(isolatedToBackend)
    }
}
