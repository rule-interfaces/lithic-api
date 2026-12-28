public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderIndividualResponse: Hashable, Sendable, JSON.Coded {
        public var address: Lithic.Address
        public var dob: String
        public var email: String
        public var firstName: String
        public var lastName: String
        public var phoneNumber: String
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(address: Lithic.Address, dob: String, email: String, firstName: String, lastName: String, phoneNumber: String, entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.address = address
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.phoneNumber = phoneNumber
            self.entityToken = entityToken
        }
    }
}
