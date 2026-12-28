public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbedSessionResponse: Hashable, Sendable, JSON.Coded {
        public var session: String

        public init(session: String) {
            self.session = session
        }
    }
}
