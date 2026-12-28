import Coder_Macros
public import JSON
public import JSON_Macros

extension Lithic.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var message: String?
        public var error: String?
        public var debuggingRequestId: String?

        public init(message: String? = nil, error: String? = nil, debuggingRequestId: String? = nil) {
            self.message = message
            self.error = error
            self.debuggingRequestId = debuggingRequestId
        }
    }
}

extension Lithic.Failure.Explanation {
    public var reason: String? { message ?? error }
}
