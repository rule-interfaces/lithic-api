public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KybDelegatedIndividual: Hashable, Sendable, JSON.Coded {
        public var firstName: String
        public var lastName: String
        public var address: Lithic.Address?
        public var dob: String?
        public var email: String?
        public var governmentId: String?
        public var phoneNumber: String?

        public init(firstName: String, lastName: String, address: Lithic.Address? = nil, dob: String? = nil, email: String? = nil, governmentId: String? = nil, phoneNumber: String? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.address = address
            self.dob = dob
            self.email = email
            self.governmentId = governmentId
            self.phoneNumber = phoneNumber
        }
    }
}

extension Lithic.KybDelegatedIndividual: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "firstName": firstName as Any,
                "lastName": lastName as Any,
                "address": address as Any,
                "dob": dob as Any,
                "email": email as Any,
                "governmentId": governmentId.map { _ in "hidden" } as Any,
                "phoneNumber": phoneNumber as Any,
            ],
            displayStyle: .struct
        )
    }
}
