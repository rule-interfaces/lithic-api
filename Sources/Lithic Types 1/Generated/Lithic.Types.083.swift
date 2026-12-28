public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        public var acceptorId: String
        public var acquiringInstitutionId: String
        public var city: String
        public var country: String
        public var descriptor: String
        public var mcc: String
        public var state: String

        public init(acceptorId: String, acquiringInstitutionId: String, city: String, country: String, descriptor: String, mcc: String, state: String) {
            self.acceptorId = acceptorId
            self.acquiringInstitutionId = acquiringInstitutionId
            self.city = city
            self.country = country
            self.descriptor = descriptor
            self.mcc = mcc
            self.state = state
        }
    }
}
