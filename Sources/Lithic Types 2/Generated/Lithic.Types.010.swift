public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchRequest: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var phoneNumber: String?
        public var address: Lithic.AddressPatch?
        public var businessAccountToken: String?
        public var firstName: String?
        public var lastName: String?
        public var legalBusinessName: String?

        public init(
            email: String? = nil,
            phoneNumber: String? = nil,
            address: Lithic.AddressPatch? = nil,
            businessAccountToken: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            legalBusinessName: String? = nil
        ) {
            self.email = email
            self.phoneNumber = phoneNumber
            self.address = address
            self.businessAccountToken = businessAccountToken
            self.firstName = firstName
            self.lastName = lastName
            self.legalBusinessName = legalBusinessName
        }
    }
}
