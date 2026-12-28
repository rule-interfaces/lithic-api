public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalBankAccountAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String
        public var city: String
        public var state: String
        public var postalCode: String
        public var country: String
        public var address2: String?

        public init(address1: String, city: String, state: String, postalCode: String, country: String, address2: String? = nil) {
            self.address1 = address1
            self.city = city
            self.state = state
            self.postalCode = postalCode
            self.country = country
            self.address2 = address2
        }
    }
}
