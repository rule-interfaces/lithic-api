public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCredentialsDevice: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String
        public var type: String
        public var brand: String
        public var applicationName: String

        public init(ipAddress: String, type: String, brand: String, applicationName: String) {
            self.ipAddress = ipAddress
            self.type = type
            self.brand = brand
            self.applicationName = applicationName
        }
    }
}
