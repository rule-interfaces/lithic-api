public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String
        public var city: String
        public var country: String
        public var address2: String?
        public var postalCode: String?
        public var state: String?

        public init(address1: String, city: String, country: String, address2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.address1 = address1
            self.city = city
            self.country = country
            self.address2 = address2
            self.postalCode = postalCode
            self.state = state
        }
    }
}
