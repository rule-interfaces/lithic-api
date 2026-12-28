public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookTransferEvent: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var type: Lithic.BookTransferEvent.TypeValue
        public var result: Lithic.BookTransferEvent.Result
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var subtype: String
        public var memo: String
        public var detailedResults: [Lithic.BookTransferEvent.DetailedResults]

        public init(
            amount: Int64,
            type: Lithic.BookTransferEvent.TypeValue,
            result: Lithic.BookTransferEvent.Result,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            subtype: String,
            memo: String,
            detailedResults: [Lithic.BookTransferEvent.DetailedResults]
        ) {
            self.amount = amount
            self.type = type
            self.result = result
            self.created = created
            self.token = token
            self.subtype = subtype
            self.memo = memo
            self.detailedResults = detailedResults
        }
    }
}

extension Lithic.BookTransferEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ATM_BALANCE_INQUIRY": .atmBalanceInquiry
            case "ATM_WITHDRAWAL": .atmWithdrawal
            case "ATM_DECLINE": .atmDecline
            case "INTERNATIONAL_ATM_WITHDRAWAL": .internationalAtmWithdrawal
            case "INACTIVITY": .inactivity
            case "STATEMENT": .statement
            case "MONTHLY": .monthly
            case "QUARTERLY": .quarterly
            case "ANNUAL": .annual
            case "CUSTOMER_SERVICE": .customerService
            case "ACCOUNT_MAINTENANCE": .accountMaintenance
            case "ACCOUNT_ACTIVATION": .accountActivation
            case "ACCOUNT_CLOSURE": .accountClosure
            case "CARD_REPLACEMENT": .cardReplacement
            case "CARD_DELIVERY": .cardDelivery
            case "CARD_CREATE": .cardCreate
            case "CURRENCY_CONVERSION": .currencyConversion
            case "INTEREST": .interest
            case "LATE_PAYMENT": .latePayment
            case "BILL_PAYMENT": .billPayment
            case "PAYMENT_FEE": .paymentFee
            case "CASH_BACK": .cashBack
            case "ACCOUNT_TO_ACCOUNT": .accountToAccount
            case "CARD_TO_CARD": .cardToCard
            case "DISBURSE": .disburse
            case "BILLING_ERROR": .billingError
            case "LOSS_WRITE_OFF": .lossWriteOff
            case "EXPIRED_CARD": .expiredCard
            case "EARLY_DERECOGNITION": .earlyDerecognition
            case "ESCHEATMENT": .escheatment
            case "INACTIVITY_FEE_DOWN": .inactivityFeeDown
            case "PROVISIONAL_CREDIT": .provisionalCredit
            case "DISPUTE_WON": .disputeWon
            case "SERVICE": .service
            case "TRANSFER": .transfer
            case "COLLECTION": .collection
            case "LITHIC_PROGRAM_TRANSFER": .lithicProgramTransfer
            case "BANK_PROGRAM_TRANSFER": .bankProgramTransfer
            case "INSTANCE_TO_INSTANCE": .instanceToInstance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmBalanceInquiry: "ATM_BALANCE_INQUIRY"
        case .atmWithdrawal: "ATM_WITHDRAWAL"
        case .atmDecline: "ATM_DECLINE"
        case .internationalAtmWithdrawal: "INTERNATIONAL_ATM_WITHDRAWAL"
        case .inactivity: "INACTIVITY"
        case .statement: "STATEMENT"
        case .monthly: "MONTHLY"
        case .quarterly: "QUARTERLY"
        case .annual: "ANNUAL"
        case .customerService: "CUSTOMER_SERVICE"
        case .accountMaintenance: "ACCOUNT_MAINTENANCE"
        case .accountActivation: "ACCOUNT_ACTIVATION"
        case .accountClosure: "ACCOUNT_CLOSURE"
        case .cardReplacement: "CARD_REPLACEMENT"
        case .cardDelivery: "CARD_DELIVERY"
        case .cardCreate: "CARD_CREATE"
        case .currencyConversion: "CURRENCY_CONVERSION"
        case .interest: "INTEREST"
        case .latePayment: "LATE_PAYMENT"
        case .billPayment: "BILL_PAYMENT"
        case .paymentFee: "PAYMENT_FEE"
        case .cashBack: "CASH_BACK"
        case .accountToAccount: "ACCOUNT_TO_ACCOUNT"
        case .cardToCard: "CARD_TO_CARD"
        case .disburse: "DISBURSE"
        case .billingError: "BILLING_ERROR"
        case .lossWriteOff: "LOSS_WRITE_OFF"
        case .expiredCard: "EXPIRED_CARD"
        case .earlyDerecognition: "EARLY_DERECOGNITION"
        case .escheatment: "ESCHEATMENT"
        case .inactivityFeeDown: "INACTIVITY_FEE_DOWN"
        case .provisionalCredit: "PROVISIONAL_CREDIT"
        case .disputeWon: "DISPUTE_WON"
        case .service: "SERVICE"
        case .transfer: "TRANSFER"
        case .collection: "COLLECTION"
        case .lithicProgramTransfer: "LITHIC_PROGRAM_TRANSFER"
        case .bankProgramTransfer: "BANK_PROGRAM_TRANSFER"
        case .instanceToInstance: "INSTANCE_TO_INSTANCE"
        case .other(let value): value
        }
    }
}

extension Lithic.BookTransferEvent.Result {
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

extension Lithic.BookTransferEvent.DetailedResults {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "FUNDS_INSUFFICIENT": .fundsInsufficient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .fundsInsufficient: "FUNDS_INSUFFICIENT"
        case .other(let value): value
        }
    }
}

extension Lithic.BookTransferEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmBalanceInquiry
        case atmWithdrawal
        case atmDecline
        case internationalAtmWithdrawal
        case inactivity
        case statement
        case monthly
        case quarterly
        case annual
        case customerService
        case accountMaintenance
        case accountActivation
        case accountClosure
        case cardReplacement
        case cardDelivery
        case cardCreate
        case currencyConversion
        case interest
        case latePayment
        case billPayment
        case paymentFee
        case cashBack
        case accountToAccount
        case cardToCard
        case disburse
        case billingError
        case lossWriteOff
        case expiredCard
        case earlyDerecognition
        case escheatment
        case inactivityFeeDown
        case provisionalCredit
        case disputeWon
        case service
        case transfer
        case collection
        case lithicProgramTransfer
        case bankProgramTransfer
        case instanceToInstance
        case other(String)
    }
}

extension Lithic.BookTransferEvent {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.BookTransferEvent {
    public enum DetailedResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case fundsInsufficient
        case other(String)
    }
}
