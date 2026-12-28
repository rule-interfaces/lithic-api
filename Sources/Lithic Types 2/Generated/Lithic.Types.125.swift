public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebPushProvisioningResponseHeader: Hashable, Sendable, JSON.Coded {
        public var kid: String?

        public init(kid: String? = nil) {
            self.kid = kid
        }
    }
}
