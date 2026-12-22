#if !hasFeature(Embedded)
    public import IO

    extension IO.Runner {

        public static var unimplemented: IO.Runner {
            IO.Runner(
                actor: Unimplemented.shared,
                shutdown: { fatalError("IO.Runner.unimplemented.shutdown() was called") }
            )
        }
    }

    extension IO {

        public init(capabilities: Capabilities) {
            self.init(capabilities: capabilities, runner: IO.Runner.unimplemented)
        }
    }

    private actor Unimplemented {
        static let shared = Unimplemented()

        nonisolated var unownedExecutor: UnownedSerialExecutor {
            fatalError("IO.Runner.unimplemented.actor was used")
        }
    }
#endif
