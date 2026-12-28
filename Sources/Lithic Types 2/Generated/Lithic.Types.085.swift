public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppleWebPushProvisioningResponse: Hashable, Sendable, JSON.Coded {
        public var jws: Lithic.WebPushProvisioningResponseJws
        public var state: String

        public init(jws: Lithic.WebPushProvisioningResponseJws, state: String) {
            self.jws = jws
            self.state = state
        }
    }
}
