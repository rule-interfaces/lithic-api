public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressPatch: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var postalCode: String?
        public var state: String?

        public init(address1: String? = nil, address2: String? = nil, city: String? = nil, country: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.country = country
            self.postalCode = postalCode
            self.state = state
        }
    }
}
