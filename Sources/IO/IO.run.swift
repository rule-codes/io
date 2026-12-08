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
