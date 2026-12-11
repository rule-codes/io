#if !hasFeature(Embedded)
    extension IO {

        @frozen public struct Runner: Sendable {

            public let actor: any Actor

            public let shutdown: @Sendable () async -> Void

            public init(
                actor: any Actor,
                shutdown: @Sendable @escaping () async -> Void
            ) {
                self.actor = actor
                self.shutdown = shutdown
            }
        }
    }
#endif
