public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderBusinessResponse: Hashable, Sendable, JSON.Coded {
        public var address: Lithic.Address
        public var dbaBusinessName: String
        public var governmentId: String
        public var legalBusinessName: String
        public var phoneNumbers: [String]
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var parentCompany: String?

        public init(
            address: Lithic.Address,
            dbaBusinessName: String,
            governmentId: String,
            legalBusinessName: String,
            phoneNumbers: [String],
            entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            parentCompany: String? = nil
        ) {
            self.address = address
            self.dbaBusinessName = dbaBusinessName
            self.governmentId = governmentId
            self.legalBusinessName = legalBusinessName
            self.phoneNumbers = phoneNumbers
            self.entityToken = entityToken
            self.parentCompany = parentCompany
        }
    }
}

extension Lithic.AccountHolderBusinessResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "address": address as Any,
                "dbaBusinessName": dbaBusinessName as Any,
                "governmentId": "hidden",
                "legalBusinessName": legalBusinessName as Any,
                "phoneNumbers": phoneNumbers as Any,
                "entityToken": entityToken as Any,
                "parentCompany": parentCompany as Any,
            ],
            displayStyle: .struct
        )
    }
}
