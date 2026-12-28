public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String
        public var city: String
        public var country: String
        public var firstName: String
        public var lastName: String
        public var postalCode: String
        public var state: String
        public var address2: String?
        public var email: String?
        public var line2Text: String?
        public var phoneNumber: String?

        public init(
            address1: String,
            city: String,
            country: String,
            firstName: String,
            lastName: String,
            postalCode: String,
            state: String,
            address2: String? = nil,
            email: String? = nil,
            line2Text: String? = nil,
            phoneNumber: String? = nil
        ) {
            self.address1 = address1
            self.city = city
            self.country = country
            self.firstName = firstName
            self.lastName = lastName
            self.postalCode = postalCode
            self.state = state
            self.address2 = address2
            self.email = email
            self.line2Text = line2Text
            self.phoneNumber = phoneNumber
        }
    }
}
