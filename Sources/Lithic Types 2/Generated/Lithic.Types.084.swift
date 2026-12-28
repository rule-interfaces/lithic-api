public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KybBusinessEntity: Hashable, Sendable, JSON.Coded {
        public var address: Lithic.EntityAddress
        public var governmentId: String
        public var legalBusinessName: String
        public var phoneNumbers: [String]
        public var dbaBusinessName: String?
        public var parentCompany: String?

        public init(address: Lithic.EntityAddress, governmentId: String, legalBusinessName: String, phoneNumbers: [String], dbaBusinessName: String? = nil, parentCompany: String? = nil) {
            self.address = address
            self.governmentId = governmentId
            self.legalBusinessName = legalBusinessName
            self.phoneNumbers = phoneNumbers
            self.dbaBusinessName = dbaBusinessName
            self.parentCompany = parentCompany
        }
    }
}

extension Lithic.KybBusinessEntity: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "address": address as Any,
                "governmentId": "hidden",
                "legalBusinessName": legalBusinessName as Any,
                "phoneNumbers": phoneNumbers as Any,
                "dbaBusinessName": dbaBusinessName as Any,
                "parentCompany": parentCompany as Any,
            ],
            displayStyle: .struct
        )
    }
}
