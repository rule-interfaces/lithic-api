public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettlementDetail: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currency: String
        public var disputesGrossAmount: Int64
        public var eventTokens: [String]
        public var institution: String
        public var interchangeFeeExtendedPrecision: Int64
        public var interchangeGrossAmount: Int64
        public var network: Lithic.SettlementDetail.Network
        public var otherFeesDetails: Lithic.SettlementDetail.OtherFeesDetails
        public var otherFeesGrossAmount: Int64
        public var reportDate: String
        public var settlementDate: String
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var transactionsGrossAmount: Int64
        public var type: Lithic.SettlementDetail.TypeValue
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var feeDescription: String?
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            currency: String,
            disputesGrossAmount: Int64,
            eventTokens: [String],
            institution: String,
            interchangeFeeExtendedPrecision: Int64,
            interchangeGrossAmount: Int64,
            network: Lithic.SettlementDetail.Network,
            otherFeesDetails: Lithic.SettlementDetail.OtherFeesDetails,
            otherFeesGrossAmount: Int64,
            reportDate: String,
            settlementDate: String,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            transactionsGrossAmount: Int64,
            type: Lithic.SettlementDetail.TypeValue,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            feeDescription: String? = nil,
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.created = created
            self.currency = currency
            self.disputesGrossAmount = disputesGrossAmount
            self.eventTokens = eventTokens
            self.institution = institution
            self.interchangeFeeExtendedPrecision = interchangeFeeExtendedPrecision
            self.interchangeGrossAmount = interchangeGrossAmount
            self.network = network
            self.otherFeesDetails = otherFeesDetails
            self.otherFeesGrossAmount = otherFeesGrossAmount
            self.reportDate = reportDate
            self.settlementDate = settlementDate
            self.token = token
            self.transactionsGrossAmount = transactionsGrossAmount
            self.type = type
            self.updated = updated
            self.accountToken = accountToken
            self.cardProgramToken = cardProgramToken
            self.cardToken = cardToken
            self.feeDescription = feeDescription
            self.transactionToken = transactionToken
        }
    }
}

extension Lithic.SettlementDetail.Network {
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

extension Lithic.SettlementDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADJUSTMENT": .adjustment
            case "ARBITRATION": .arbitration
            case "CHARGEBACK": .chargeback
            case "CLEARING": .clearing
            case "COLLABORATION": .collaboration
            case "FEE": .fee
            case "FINAL_CHARGEBACK": .finalChargeback
            case "FINANCIAL": .financial
            case "NON_FINANCIAL": .nonFinancial
            case "PREARBITRATION": .prearbitration
            case "REPRESENTMENT": .representment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "ADJUSTMENT"
        case .arbitration: "ARBITRATION"
        case .chargeback: "CHARGEBACK"
        case .clearing: "CLEARING"
        case .collaboration: "COLLABORATION"
        case .fee: "FEE"
        case .finalChargeback: "FINAL_CHARGEBACK"
        case .financial: "FINANCIAL"
        case .nonFinancial: "NON_FINANCIAL"
        case .prearbitration: "PREARBITRATION"
        case .representment: "REPRESENTMENT"
        case .other(let value): value
        }
    }
}

extension Lithic.SettlementDetail {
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

extension Lithic.SettlementDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtherFeesDetails: Hashable, Sendable, JSON.Coded {
        @Named("ISA")
        public var isa: Int64?

        public init(isa: Int64? = nil) {
            self.isa = isa
        }
    }
}

extension Lithic.SettlementDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case arbitration
        case chargeback
        case clearing
        case collaboration
        case fee
        case finalChargeback
        case financial
        case nonFinancial
        case prearbitration
        case representment
        case other(String)
    }
}
