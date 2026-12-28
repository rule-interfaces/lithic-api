public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BookTransfers: BookTransfers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts2.V1.BookTransfers.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts2.V1.BookTransfers.Reply.List
            func create(_ request: LithicContracts2.V1.BookTransfers.Request.Create) async throws(Lithic.Failure) -> Lithic.BookTransferTransaction
            func get(bookTransferToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BookTransferTransaction
            func retry(
                bookTransferToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.BookTransfers.Request.Retry
            ) async throws(Lithic.Failure) -> Lithic.BookTransferTransaction
            func reverse(
                bookTransferToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.BookTransfers.Request.Reverse
            ) async throws(Lithic.Failure) -> Lithic.BookTransferTransaction
        }
    }
}

extension LithicContracts2.V1.BookTransfers: HTTP.Interface {}

extension LithicContracts2.V1.BookTransfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/book_transfers"
        HTTP.Query.form(LithicContracts2.V1.BookTransfers.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.BookTransfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/book_transfers"
        HTTP.Body.json(LithicContracts2.V1.BookTransfers.Request.Create.self)
    }
}

extension LithicContracts2.V1.BookTransfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/book_transfers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.BookTransfers.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/book_transfers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "retry"
        HTTP.Body.json(LithicContracts2.V1.BookTransfers.Request.Retry.self)
    }
}

extension LithicContracts2.V1.BookTransfers.Reverse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/book_transfers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reverse"
        HTTP.Body.json(LithicContracts2.V1.BookTransfers.Request.Reverse.self)
    }
}

extension LithicContracts2.V1.BookTransfers {
    public enum Request {}
}

extension LithicContracts2.V1.BookTransfers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var category: LithicContracts2.V1.BookTransfers.Request.ListQuery.Category?
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var result: LithicContracts2.V1.BookTransfers.Request.ListQuery.Result?
        public var status: LithicContracts2.V1.BookTransfers.Request.ListQuery.Status?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            category: LithicContracts2.V1.BookTransfers.Request.ListQuery.Category? = nil,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            result: LithicContracts2.V1.BookTransfers.Request.ListQuery.Result? = nil,
            status: LithicContracts2.V1.BookTransfers.Request.ListQuery.Status? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.category = category
            self.financialAccountToken = financialAccountToken
            self.businessAccountToken = businessAccountToken
            self.accountToken = accountToken
            self.result = result
            self.status = status
            self.begin = begin
            self.endingBefore = endingBefore
            self.end = end
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts2.V1.BookTransfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var category: LithicContracts2.V1.BookTransfers.Request.Create.Category
        public var fromFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var subtype: String
        public var toFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: LithicContracts2.V1.BookTransfers.Request.Create.TypeValue
        public var memo: String?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var externalId: String?
        public var onClosedAccount: LithicContracts2.V1.BookTransfers.Request.Create.OnClosedAccount?
        public var holdToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            amount: Int64,
            category: LithicContracts2.V1.BookTransfers.Request.Create.Category,
            fromFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            subtype: String,
            toFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: LithicContracts2.V1.BookTransfers.Request.Create.TypeValue,
            memo: String? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            externalId: String? = nil,
            onClosedAccount: LithicContracts2.V1.BookTransfers.Request.Create.OnClosedAccount? = nil,
            holdToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.amount = amount
            self.category = category
            self.fromFinancialAccountToken = fromFinancialAccountToken
            self.subtype = subtype
            self.toFinancialAccountToken = toFinancialAccountToken
            self.type = type
            self.memo = memo
            self.token = token
            self.externalId = externalId
            self.onClosedAccount = onClosedAccount
            self.holdToken = holdToken
        }
    }
}

extension LithicContracts2.V1.BookTransfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retry: Hashable, Sendable, JSON.Coded {
        public var retryToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(retryToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.retryToken = retryToken
        }
    }
}

extension LithicContracts2.V1.BookTransfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reverse: Hashable, Sendable, JSON.Coded {
        public var memo: String?

        public init(memo: String? = nil) {
            self.memo = memo
        }
    }
}

extension LithicContracts2.V1.BookTransfers {
    public enum Reply {}
}

extension LithicContracts2.V1.BookTransfers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.BookTransferTransaction]
        public var hasMore: Bool

        public init(data: [Lithic.BookTransferTransaction], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts2.V1.BookTransfers.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.BookTransfers.Request.ListQuery.Result {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.BookTransfers.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.BookTransfers.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment = "ADJUSTMENT"
        case balanceOrFunding = "BALANCE_OR_FUNDING"
        case derecognition = "DERECOGNITION"
        case dispute = "DISPUTE"
        case fee = "FEE"
        case `internal` = "INTERNAL"
        case reward = "REWARD"
        case programFunding = "PROGRAM_FUNDING"
        case programTransfer = "PROGRAM_TRANSFER"
        case transfer = "TRANSFER"
    }
}

extension LithicContracts2.V1.BookTransfers.Request.ListQuery {
    public enum Result: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case approved = "APPROVED"
        case declined = "DECLINED"
    }
}

extension LithicContracts2.V1.BookTransfers.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case declined = "DECLINED"
        case settled = "SETTLED"
    }
}

extension LithicContracts2.V1.BookTransfers.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADJUSTMENT": .adjustment
            case "BALANCE_OR_FUNDING": .balanceOrFunding
            case "DERECOGNITION": .derecognition
            case "DISPUTE": .dispute
            case "FEE": .fee
            case "INTERNAL": .`internal`
            case "REWARD": .reward
            case "PROGRAM_FUNDING": .programFunding
            case "PROGRAM_TRANSFER": .programTransfer
            case "TRANSFER": .transfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "ADJUSTMENT"
        case .balanceOrFunding: "BALANCE_OR_FUNDING"
        case .derecognition: "DERECOGNITION"
        case .dispute: "DISPUTE"
        case .fee: "FEE"
        case .`internal`: "INTERNAL"
        case .reward: "REWARD"
        case .programFunding: "PROGRAM_FUNDING"
        case .programTransfer: "PROGRAM_TRANSFER"
        case .transfer: "TRANSFER"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.BookTransfers.Request.Create.TypeValue {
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

extension LithicContracts2.V1.BookTransfers.Request.Create.OnClosedAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAIL": .fail
            case "USE_SUSPENSE": .useSuspense
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "FAIL"
        case .useSuspense: "USE_SUSPENSE"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.BookTransfers.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case balanceOrFunding
        case derecognition
        case dispute
        case fee
        case `internal`
        case reward
        case programFunding
        case programTransfer
        case transfer
        case other(String)
    }
}

extension LithicContracts2.V1.BookTransfers.Request.Create {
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

extension LithicContracts2.V1.BookTransfers.Request.Create {
    public enum OnClosedAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case useSuspense
        case other(String)
    }
}
