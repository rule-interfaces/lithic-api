public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceLocation: Hashable, Sendable, JSON.Coded {
        public var streetAddress: String?
        public var city: String?
        public var state: String?
        public var country: String?
        public var postalCode: String?

        public init(streetAddress: String? = nil, city: String? = nil, state: String? = nil, country: String? = nil, postalCode: String? = nil) {
            self.streetAddress = streetAddress
            self.city = city
            self.state = state
            self.country = country
            self.postalCode = postalCode
        }
    }
}
