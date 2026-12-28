public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KybBusinessEntityPatch: Hashable, Sendable, JSON.Coded {
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var address: Lithic.AddressPatch?
        public var dbaBusinessName: String?
        public var governmentId: String?
        public var legalBusinessName: String?
        public var parentCompany: String?
        public var phoneNumbers: [String]?

        public init(
            entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            address: Lithic.AddressPatch? = nil,
            dbaBusinessName: String? = nil,
            governmentId: String? = nil,
            legalBusinessName: String? = nil,
            parentCompany: String? = nil,
            phoneNumbers: [String]? = nil
        ) {
            self.entityToken = entityToken
            self.address = address
            self.dbaBusinessName = dbaBusinessName
            self.governmentId = governmentId
            self.legalBusinessName = legalBusinessName
            self.parentCompany = parentCompany
            self.phoneNumbers = phoneNumbers
        }
    }
}

extension Lithic.KybBusinessEntityPatch: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "entityToken": entityToken as Any,
                "address": address as Any,
                "dbaBusinessName": dbaBusinessName as Any,
                "governmentId": governmentId.map { _ in "hidden" } as Any,
                "legalBusinessName": legalBusinessName as Any,
                "parentCompany": parentCompany as Any,
                "phoneNumbers": phoneNumbers as Any,
            ],
            displayStyle: .struct
        )
    }
}
