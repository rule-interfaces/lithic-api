public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KybDelegatedBusinessEntity: Hashable, Sendable, JSON.Coded {
        public var address: Lithic.Address
        public var legalBusinessName: String
        public var dbaBusinessName: String?
        public var governmentId: String?
        public var parentCompany: String?
        public var phoneNumbers: [String]?

        public init(address: Lithic.Address, legalBusinessName: String, dbaBusinessName: String? = nil, governmentId: String? = nil, parentCompany: String? = nil, phoneNumbers: [String]? = nil) {
            self.address = address
            self.legalBusinessName = legalBusinessName
            self.dbaBusinessName = dbaBusinessName
            self.governmentId = governmentId
            self.parentCompany = parentCompany
            self.phoneNumbers = phoneNumbers
        }
    }
}

extension Lithic.KybDelegatedBusinessEntity: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "address": address as Any,
                "legalBusinessName": legalBusinessName as Any,
                "dbaBusinessName": dbaBusinessName as Any,
                "governmentId": governmentId.map { _ in "hidden" } as Any,
                "parentCompany": parentCompany as Any,
                "phoneNumbers": phoneNumbers as Any,
            ],
            displayStyle: .struct
        )
    }
}
