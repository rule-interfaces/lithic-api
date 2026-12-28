public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WirePartyDetails: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var accountNumber: String?
        public var agentName: String?
        public var agentId: String?

        public init(name: String? = nil, accountNumber: String? = nil, agentName: String? = nil, agentId: String? = nil) {
            self.name = name
            self.accountNumber = accountNumber
            self.agentName = agentName
            self.agentId = agentId
        }
    }
}

extension Lithic.WirePartyDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "accountNumber": accountNumber.map { _ in "hidden" } as Any,
                "agentName": agentName as Any,
                "agentId": agentId as Any,
            ],
            displayStyle: .struct
        )
    }
}
