// UNFROZEN: its stored fields differ per platform and are still being designed
public struct IO<Capabilities: Sendable>: Sendable {

    public let capabilities: Capabilities

    #if !hasFeature(Embedded)
        public let runner: Runner

        public init(capabilities: Capabilities, runner: Runner) {
            self.capabilities = capabilities
            self.runner = runner
        }
    #else
        public init(capabilities: Capabilities) {
            self.capabilities = capabilities
        }
    #endif
}

#if !hasFeature(Embedded)
    public import Standard_Library_Extensions

    extension IO {

        @inlinable
        public var unownedExecutor: UnownedSerialExecutor {
            unsafe runner.actor.unownedExecutor
        }

        @inlinable
        public func run<R, Failure: Swift.Error>(
            _ body: @Sendable (isolated any Actor) async throws(Failure) -> sending R
        ) async throws(Failure) -> sending R {
            try await runner.actor.run(body)
        }
    }
#endif
