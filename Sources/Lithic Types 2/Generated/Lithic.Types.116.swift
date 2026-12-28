public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebPushProvisioningResponseJws: Hashable, Sendable, JSON.Coded {
        public var header: Lithic.WebPushProvisioningResponseHeader?
        public var protected: String?
        public var payload: String?
        public var signature: String?

        public init(header: Lithic.WebPushProvisioningResponseHeader? = nil, protected: String? = nil, payload: String? = nil, signature: String? = nil) {
            self.header = header
            self.protected = protected
            self.payload = payload
            self.signature = signature
        }
    }
}
