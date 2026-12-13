#if !hasFeature(Embedded)
    extension IO {

        // UNFROZEN: a runtime handle that will grow with what a runner controls
        public struct Runner: Sendable {

            public let actor: any Actor

            public let shutdown: @Sendable () async -> Void

            public init(
                actor: some Actor,
                shutdown: @Sendable @escaping () async -> Void
            ) {
                self.actor = actor
                self.shutdown = shutdown
            }
        }
    }
#endif
