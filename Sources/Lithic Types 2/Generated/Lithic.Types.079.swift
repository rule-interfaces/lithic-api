public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KybIndividualPatch: Hashable, Sendable, JSON.Coded {
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var address: Lithic.AddressPatch?
        public var dob: String?
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var phoneNumber: String?
        public var governmentId: String?

        public init(
            entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            address: Lithic.AddressPatch? = nil,
            dob: String? = nil,
            email: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phoneNumber: String? = nil,
            governmentId: String? = nil
        ) {
            self.entityToken = entityToken
            self.address = address
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.phoneNumber = phoneNumber
            self.governmentId = governmentId
        }
    }
}

extension Lithic.KybIndividualPatch: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "entityToken": entityToken as Any,
                "address": address as Any,
                "dob": dob as Any,
                "email": email as Any,
                "firstName": firstName as Any,
                "lastName": lastName as Any,
                "phoneNumber": phoneNumber as Any,
                "governmentId": governmentId.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
