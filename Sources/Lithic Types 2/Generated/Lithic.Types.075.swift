public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessEntity: Hashable, Sendable, JSON.Coded {
        public var address: Lithic.Address
        public var governmentId: String
        public var legalBusinessName: String
        public var phoneNumbers: [String]
        public var dbaBusinessName: String?
        public var parentCompany: String?

        public init(address: Lithic.Address, governmentId: String, legalBusinessName: String, phoneNumbers: [String], dbaBusinessName: String? = nil, parentCompany: String? = nil) {
            self.address = address
            self.governmentId = governmentId
            self.legalBusinessName = legalBusinessName
            self.phoneNumbers = phoneNumbers
            self.dbaBusinessName = dbaBusinessName
            self.parentCompany = parentCompany
        }
    }
}

extension Lithic.BusinessEntity: Swift.CustomReflectable {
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
