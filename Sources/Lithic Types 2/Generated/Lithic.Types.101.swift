public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WireMethodAttributes: Hashable, Sendable, JSON.Coded {
        public var wireNetwork: Lithic.WireMethodAttributes.WireNetwork
        public var wireMessageType: String?
        public var debtor: Lithic.WirePartyDetails?
        public var creditor: Lithic.WirePartyDetails?
        public var messageId: String?
        public var remittanceInformation: String?

        public init(
            wireNetwork: Lithic.WireMethodAttributes.WireNetwork,
            wireMessageType: String? = nil,
            debtor: Lithic.WirePartyDetails? = nil,
            creditor: Lithic.WirePartyDetails? = nil,
            messageId: String? = nil,
            remittanceInformation: String? = nil
        ) {
            self.wireNetwork = wireNetwork
            self.wireMessageType = wireMessageType
            self.debtor = debtor
            self.creditor = creditor
            self.messageId = messageId
            self.remittanceInformation = remittanceInformation
        }
    }
}

extension Lithic.WireMethodAttributes.WireNetwork {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FEDWIRE": .fedwire
            case "SWIFT": .swift
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fedwire: "FEDWIRE"
        case .swift: "SWIFT"
        case .other(let value): value
        }
    }
}

extension Lithic.WireMethodAttributes {
    public enum WireNetwork: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fedwire
        case swift
        case other(String)
    }
}
