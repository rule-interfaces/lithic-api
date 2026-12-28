public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchResponse: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var email: String?
        public var phoneNumber: String?
        public var businessAccountToken: String?
        public var address: Lithic.EntityAddress?
        public var firstName: String?
        public var lastName: String?
        public var legalBusinessName: String?

        public init(
            token: String? = nil,
            email: String? = nil,
            phoneNumber: String? = nil,
            businessAccountToken: String? = nil,
            address: Lithic.EntityAddress? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            legalBusinessName: String? = nil
        ) {
            self.token = token
            self.email = email
            self.phoneNumber = phoneNumber
            self.businessAccountToken = businessAccountToken
            self.address = address
            self.firstName = firstName
            self.lastName = lastName
            self.legalBusinessName = legalBusinessName
        }
    }
}
