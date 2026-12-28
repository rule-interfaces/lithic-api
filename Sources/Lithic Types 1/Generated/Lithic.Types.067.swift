public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettlementSummaryDetails: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var disputesGrossAmount: Int64?
        public var institution: String?
        public var interchangeGrossAmount: Int64?
        public var network: Lithic.SettlementSummaryDetails.Network?
        public var otherFeesGrossAmount: Int64?
        public var settledNetAmount: Int64?
        public var transactionsGrossAmount: Int64?

        public init(
            currency: String? = nil,
            disputesGrossAmount: Int64? = nil,
            institution: String? = nil,
            interchangeGrossAmount: Int64? = nil,
            network: Lithic.SettlementSummaryDetails.Network? = nil,
            otherFeesGrossAmount: Int64? = nil,
            settledNetAmount: Int64? = nil,
            transactionsGrossAmount: Int64? = nil
        ) {
            self.currency = currency
            self.disputesGrossAmount = disputesGrossAmount
            self.institution = institution
            self.interchangeGrossAmount = interchangeGrossAmount
            self.network = network
            self.otherFeesGrossAmount = otherFeesGrossAmount
            self.settledNetAmount = settledNetAmount
            self.transactionsGrossAmount = transactionsGrossAmount
        }
    }
}

extension Lithic.SettlementSummaryDetails.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLPOINT": .allpoint
            case "AMEX": .amex
            case "INTERLINK": .interlink
            case "MAESTRO": .maestro
            case "MASTERCARD": .mastercard
            case "UNKNOWN": .unknown
            case "VISA": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allpoint: "ALLPOINT"
        case .amex: "AMEX"
        case .interlink: "INTERLINK"
        case .maestro: "MAESTRO"
        case .mastercard: "MASTERCARD"
        case .unknown: "UNKNOWN"
        case .visa: "VISA"
        case .other(let value): value
        }
    }
}

extension Lithic.SettlementSummaryDetails {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allpoint
        case amex
        case interlink
        case maestro
        case mastercard
        case unknown
        case visa
        case other(String)
    }
}
