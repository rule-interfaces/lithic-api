public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionMerchant: Hashable, Sendable, JSON.Coded {
        public var acceptorId: String
        public var acquiringInstitutionId: String
        public var city: String
        public var country: String
        public var descriptor: String
        public var mcc: String
        public var state: String
        public var postalCode: String?
        public var streetAddress: String?
        public var phoneNumber: String?

        public init(
            acceptorId: String,
            acquiringInstitutionId: String,
            city: String,
            country: String,
            descriptor: String,
            mcc: String,
            state: String,
            postalCode: String? = nil,
            streetAddress: String? = nil,
            phoneNumber: String? = nil
        ) {
            self.acceptorId = acceptorId
            self.acquiringInstitutionId = acquiringInstitutionId
            self.city = city
            self.country = country
            self.descriptor = descriptor
            self.mcc = mcc
            self.state = state
            self.postalCode = postalCode
            self.streetAddress = streetAddress
            self.phoneNumber = phoneNumber
        }
    }
}
