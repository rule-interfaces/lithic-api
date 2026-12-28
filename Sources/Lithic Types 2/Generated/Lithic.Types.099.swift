public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialTransaction: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Lithic.FinancialTransaction.Status
        public let family: Lithic.FinancialTransaction.Family
        public var category: Lithic.FinancialTransaction.Category
        public var result: Lithic.FinancialTransaction.Result
        public var currency: String
        public var settledAmount: Int64
        public var pendingAmount: Int64
        public var events: [Lithic.FinancialEvent]
        public var descriptor: String
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.FinancialTransaction.Status,
            category: Lithic.FinancialTransaction.Category,
            result: Lithic.FinancialTransaction.Result,
            currency: String,
            settledAmount: Int64,
            pendingAmount: Int64,
            events: [Lithic.FinancialEvent],
            descriptor: String,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.category = category
            self.result = result
            self.currency = currency
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.events = events
            self.descriptor = descriptor
            self.financialAccountToken = financialAccountToken
            self.family = .`internal`
        }

        private init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.FinancialTransaction.Status,
            family: Lithic.FinancialTransaction.Family,
            category: Lithic.FinancialTransaction.Category,
            result: Lithic.FinancialTransaction.Result,
            currency: String,
            settledAmount: Int64,
            pendingAmount: Int64,
            events: [Lithic.FinancialEvent],
            descriptor: String,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.family = family
            self.category = category
            self.result = result
            self.currency = currency
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.events = events
            self.descriptor = descriptor
            self.financialAccountToken = financialAccountToken
        }
    }
}

extension Lithic.FinancialTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SETTLED": .settled
            case "DECLINED": .declined
            case "REVERSED": .reversed
            case "CANCELED": .canceled
            case "RETURNED": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .settled: "SETTLED"
        case .declined: "DECLINED"
        case .reversed: "REVERSED"
        case .canceled: "CANCELED"
        case .returned: "RETURNED"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialTransaction.Family {
    public var description: String { rawValue }
}

extension Lithic.FinancialTransaction.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH": .ach
            case "WIRE": .wire
            case "STABLECOIN": .stablecoin
            case "INTRA_BANK": .intraBank
            case "BALANCE_OR_FUNDING": .balanceOrFunding
            case "FEE": .fee
            case "REWARD": .reward
            case "ADJUSTMENT": .adjustment
            case "DERECOGNITION": .derecognition
            case "DISPUTE": .dispute
            case "CARD": .card
            case "EXTERNAL_ACH": .externalAch
            case "EXTERNAL_CHECK": .externalCheck
            case "EXTERNAL_FEDNOW": .externalFednow
            case "EXTERNAL_RTP": .externalRtp
            case "EXTERNAL_STABLECOIN": .externalStablecoin
            case "EXTERNAL_TRANSFER": .externalTransfer
            case "EXTERNAL_WIRE": .externalWire
            case "MANAGEMENT_ADJUSTMENT": .managementAdjustment
            case "MANAGEMENT_DISPUTE": .managementDispute
            case "MANAGEMENT_FEE": .managementFee
            case "MANAGEMENT_REWARD": .managementReward
            case "MANAGEMENT_DISBURSEMENT": .managementDisbursement
            case "HOLD": .hold
            case "PROGRAM_FUNDING": .programFunding
            case "PROGRAM_TRANSFER": .programTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ACH"
        case .wire: "WIRE"
        case .stablecoin: "STABLECOIN"
        case .intraBank: "INTRA_BANK"
        case .balanceOrFunding: "BALANCE_OR_FUNDING"
        case .fee: "FEE"
        case .reward: "REWARD"
        case .adjustment: "ADJUSTMENT"
        case .derecognition: "DERECOGNITION"
        case .dispute: "DISPUTE"
        case .card: "CARD"
        case .externalAch: "EXTERNAL_ACH"
        case .externalCheck: "EXTERNAL_CHECK"
        case .externalFednow: "EXTERNAL_FEDNOW"
        case .externalRtp: "EXTERNAL_RTP"
        case .externalStablecoin: "EXTERNAL_STABLECOIN"
        case .externalTransfer: "EXTERNAL_TRANSFER"
        case .externalWire: "EXTERNAL_WIRE"
        case .managementAdjustment: "MANAGEMENT_ADJUSTMENT"
        case .managementDispute: "MANAGEMENT_DISPUTE"
        case .managementFee: "MANAGEMENT_FEE"
        case .managementReward: "MANAGEMENT_REWARD"
        case .managementDisbursement: "MANAGEMENT_DISBURSEMENT"
        case .hold: "HOLD"
        case .programFunding: "PROGRAM_FUNDING"
        case .programTransfer: "PROGRAM_TRANSFER"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialTransaction.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case settled
        case declined
        case reversed
        case canceled
        case returned
        case other(String)
    }
}

extension Lithic.FinancialTransaction {
    public enum Family: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal` = "INTERNAL"
    }
}

extension Lithic.FinancialTransaction {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case wire
        case stablecoin
        case intraBank
        case balanceOrFunding
        case fee
        case reward
        case adjustment
        case derecognition
        case dispute
        case card
        case externalAch
        case externalCheck
        case externalFednow
        case externalRtp
        case externalStablecoin
        case externalTransfer
        case externalWire
        case managementAdjustment
        case managementDispute
        case managementFee
        case managementReward
        case managementDisbursement
        case hold
        case programFunding
        case programTransfer
        case other(String)
    }
}

extension Lithic.FinancialTransaction {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}
