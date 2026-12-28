public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosTerminal: Hashable, Sendable, JSON.Coded {
        public var attended: Bool
        public var cardRetentionCapable: Bool
        public var onPremise: Bool
        public var `operator`: Lithic.PosTerminal.Operator
        public var partialApprovalCapable: Bool
        public var pinCapability: Lithic.PosTerminal.PinCapability
        public var type: Lithic.PosTerminal.TypeValue
        public var acceptorTerminalId: String?

        public init(
            attended: Bool,
            cardRetentionCapable: Bool,
            onPremise: Bool,
            operator: Lithic.PosTerminal.Operator,
            partialApprovalCapable: Bool,
            pinCapability: Lithic.PosTerminal.PinCapability,
            type: Lithic.PosTerminal.TypeValue,
            acceptorTerminalId: String? = nil
        ) {
            self.attended = attended
            self.cardRetentionCapable = cardRetentionCapable
            self.onPremise = onPremise
            self.`operator` = `operator`
            self.partialApprovalCapable = partialApprovalCapable
            self.pinCapability = pinCapability
            self.type = type
            self.acceptorTerminalId = acceptorTerminalId
        }
    }
}

extension Lithic.PosTerminal.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMINISTRATIVE": .administrative
            case "CARDHOLDER": .cardholder
            case "CARD_ACCEPTOR": .cardAcceptor
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .administrative: "ADMINISTRATIVE"
        case .cardholder: "CARDHOLDER"
        case .cardAcceptor: "CARD_ACCEPTOR"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.PosTerminal.PinCapability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAPABLE": .capable
            case "INOPERATIVE": .inoperative
            case "NOT_CAPABLE": .notCapable
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capable: "CAPABLE"
        case .inoperative: "INOPERATIVE"
        case .notCapable: "NOT_CAPABLE"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension Lithic.PosTerminal.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMINISTRATIVE": .administrative
            case "ATM": .atm
            case "AUTHORIZATION": .authorization
            case "COUPON_MACHINE": .couponMachine
            case "DIAL_TERMINAL": .dialTerminal
            case "ECOMMERCE": .ecommerce
            case "ECR": .ecr
            case "FUEL_MACHINE": .fuelMachine
            case "HOME_TERMINAL": .homeTerminal
            case "MICR": .micr
            case "OFF_PREMISE": .offPremise
            case "PAYMENT": .payment
            case "PDA": .pda
            case "PHONE": .phone
            case "POINT": .point
            case "POS_TERMINAL": .posTerminal
            case "PUBLIC_UTILITY": .publicUtility
            case "SELF_SERVICE": .selfService
            case "TELEVISION": .television
            case "TELLER": .teller
            case "TRAVELERS_CHECK_MACHINE": .travelersCheckMachine
            case "VENDING": .vending
            case "VOICE": .voice
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .administrative: "ADMINISTRATIVE"
        case .atm: "ATM"
        case .authorization: "AUTHORIZATION"
        case .couponMachine: "COUPON_MACHINE"
        case .dialTerminal: "DIAL_TERMINAL"
        case .ecommerce: "ECOMMERCE"
        case .ecr: "ECR"
        case .fuelMachine: "FUEL_MACHINE"
        case .homeTerminal: "HOME_TERMINAL"
        case .micr: "MICR"
        case .offPremise: "OFF_PREMISE"
        case .payment: "PAYMENT"
        case .pda: "PDA"
        case .phone: "PHONE"
        case .point: "POINT"
        case .posTerminal: "POS_TERMINAL"
        case .publicUtility: "PUBLIC_UTILITY"
        case .selfService: "SELF_SERVICE"
        case .television: "TELEVISION"
        case .teller: "TELLER"
        case .travelersCheckMachine: "TRAVELERS_CHECK_MACHINE"
        case .vending: "VENDING"
        case .voice: "VOICE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.PosTerminal {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case administrative
        case cardholder
        case cardAcceptor
        case unknown
        case other(String)
    }
}

extension Lithic.PosTerminal {
    public enum PinCapability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capable
        case inoperative
        case notCapable
        case unspecified
        case other(String)
    }
}

extension Lithic.PosTerminal {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case administrative
        case atm
        case authorization
        case couponMachine
        case dialTerminal
        case ecommerce
        case ecr
        case fuelMachine
        case homeTerminal
        case micr
        case offPremise
        case payment
        case pda
        case phone
        case point
        case posTerminal
        case publicUtility
        case selfService
        case television
        case teller
        case travelersCheckMachine
        case vending
        case voice
        case unknown
        case other(String)
    }
}
