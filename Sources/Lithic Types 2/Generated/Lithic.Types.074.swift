public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KybIndividual: Hashable, Sendable, JSON.Coded {
        public var address: Lithic.Address
        public var dob: String
        public var email: String
        public var firstName: String
        public var governmentId: String
        public var lastName: String
        public var phoneNumber: String?

        public init(address: Lithic.Address, dob: String, email: String, firstName: String, governmentId: String, lastName: String, phoneNumber: String? = nil) {
            self.address = address
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.governmentId = governmentId
            self.lastName = lastName
            self.phoneNumber = phoneNumber
        }
    }
}

extension Lithic.KybIndividual: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "address": address as Any,
                "dob": dob as Any,
                "email": email as Any,
                "firstName": firstName as Any,
                "governmentId": "hidden",
                "lastName": lastName as Any,
                "phoneNumber": phoneNumber as Any,
            ],
            displayStyle: .struct
        )
    }
}
