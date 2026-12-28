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

extension LithicContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ManagementOperations: ManagementOperations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts3.V1.ManagementOperations.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.ManagementOperationTransactionsResponse
            func create(_ request: LithicContracts3.V1.ManagementOperations.Request.Create) async throws(Lithic.Failure) -> Lithic.ManagementOperationTransaction
            func get(managementOperationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.ManagementOperationTransaction
            func reverse(
                managementOperationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts3.V1.ManagementOperations.Request.Reverse
            ) async throws(Lithic.Failure) -> Lithic.ManagementOperationTransaction
        }
    }
}

extension LithicContracts3.V1.ManagementOperations: HTTP.Interface {}

extension LithicContracts3.V1.ManagementOperations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/management_operations"
        HTTP.Query.form(LithicContracts3.V1.ManagementOperations.Request.ListQuery.self)
    }
}

extension LithicContracts3.V1.ManagementOperations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/management_operations"
        HTTP.Body.json(LithicContracts3.V1.ManagementOperations.Request.Create.self)
    }
}

extension LithicContracts3.V1.ManagementOperations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/management_operations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts3.V1.ManagementOperations.Reverse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/management_operations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reverse"
        HTTP.Body.json(LithicContracts3.V1.ManagementOperations.Request.Reverse.self)
    }
}

extension LithicContracts3.V1.ManagementOperations {
    public enum Request {}
}

extension LithicContracts3.V1.ManagementOperations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var category: LithicContracts3.V1.ManagementOperations.Request.ListQuery.Category?
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: LithicContracts3.V1.ManagementOperations.Request.ListQuery.Status?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            category: LithicContracts3.V1.ManagementOperations.Request.ListQuery.Category? = nil,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: LithicContracts3.V1.ManagementOperations.Request.ListQuery.Status? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.category = category
            self.financialAccountToken = financialAccountToken
            self.businessAccountToken = businessAccountToken
            self.status = status
            self.begin = begin
            self.endingBefore = endingBefore
            self.end = end
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts3.V1.ManagementOperations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var category: LithicContracts3.V1.ManagementOperations.Request.Create.Category
        public var eventType: LithicContracts3.V1.ManagementOperations.Request.Create.EventType
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var amount: Int64
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var direction: LithicContracts3.V1.ManagementOperations.Request.Create.Direction
        public var subtype: String?
        public var memo: String?
        public var userDefinedId: String?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var onClosedAccount: LithicContracts3.V1.ManagementOperations.Request.Create.OnClosedAccount?

        public init(
            category: LithicContracts3.V1.ManagementOperations.Request.Create.Category,
            eventType: LithicContracts3.V1.ManagementOperations.Request.Create.EventType,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            amount: Int64,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            direction: LithicContracts3.V1.ManagementOperations.Request.Create.Direction,
            subtype: String? = nil,
            memo: String? = nil,
            userDefinedId: String? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            onClosedAccount: LithicContracts3.V1.ManagementOperations.Request.Create.OnClosedAccount? = nil
        ) {
            self.category = category
            self.eventType = eventType
            self.financialAccountToken = financialAccountToken
            self.amount = amount
            self.effectiveDate = effectiveDate
            self.direction = direction
            self.subtype = subtype
            self.memo = memo
            self.userDefinedId = userDefinedId
            self.token = token
            self.onClosedAccount = onClosedAccount
        }
    }
}

extension LithicContracts3.V1.ManagementOperations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reverse: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var memo: String?

        public init(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, memo: String? = nil) {
            self.effectiveDate = effectiveDate
            self.memo = memo
        }
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension LithicContracts3.V1.ManagementOperations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts3.V1.ManagementOperations.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case managementFee = "MANAGEMENT_FEE"
        case managementDispute = "MANAGEMENT_DISPUTE"
        case managementReward = "MANAGEMENT_REWARD"
        case managementAdjustment = "MANAGEMENT_ADJUSTMENT"
        case managementDisbursement = "MANAGEMENT_DISBURSEMENT"
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case settled = "SETTLED"
        case declined = "DECLINED"
        case reversed = "REVERSED"
        case canceled = "CANCELED"
        case returned = "RETURNED"
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANAGEMENT_FEE": .managementFee
            case "MANAGEMENT_DISPUTE": .managementDispute
            case "MANAGEMENT_REWARD": .managementReward
            case "MANAGEMENT_ADJUSTMENT": .managementAdjustment
            case "MANAGEMENT_DISBURSEMENT": .managementDisbursement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managementFee: "MANAGEMENT_FEE"
        case .managementDispute: "MANAGEMENT_DISPUTE"
        case .managementReward: "MANAGEMENT_REWARD"
        case .managementAdjustment: "MANAGEMENT_ADJUSTMENT"
        case .managementDisbursement: "MANAGEMENT_DISBURSEMENT"
        case .other(let value): value
        }
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.Create.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CASH_BACK": .cashBack
            case "CURRENCY_CONVERSION": .currencyConversion
            case "INSTALLMENT_FEE": .installmentFee
            case "LATE_PAYMENT": .latePayment
            case "BILLING_ERROR": .billingError
            case "PROVISIONAL_CREDIT": .provisionalCredit
            case "RETURNED_PAYMENT": .returnedPayment
            case "DISPUTE_WON": .disputeWon
            case "DISBURSE": .disburse
            case "ANNUAL": .annual
            case "QUARTERLY": .quarterly
            case "MONTHLY": .monthly
            case "FEE": .fee
            case "EXTERNAL_INTEREST_EARNED": .externalInterestEarned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cashBack: "CASH_BACK"
        case .currencyConversion: "CURRENCY_CONVERSION"
        case .installmentFee: "INSTALLMENT_FEE"
        case .latePayment: "LATE_PAYMENT"
        case .billingError: "BILLING_ERROR"
        case .provisionalCredit: "PROVISIONAL_CREDIT"
        case .returnedPayment: "RETURNED_PAYMENT"
        case .disputeWon: "DISPUTE_WON"
        case .disburse: "DISBURSE"
        case .annual: "ANNUAL"
        case .quarterly: "QUARTERLY"
        case .monthly: "MONTHLY"
        case .fee: "FEE"
        case .externalInterestEarned: "EXTERNAL_INTEREST_EARNED"
        case .other(let value): value
        }
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.Create.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.Create.OnClosedAccount {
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

extension LithicContracts3.V1.ManagementOperations.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managementFee
        case managementDispute
        case managementReward
        case managementAdjustment
        case managementDisbursement
        case other(String)
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.Create {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashBack
        case currencyConversion
        case installmentFee
        case latePayment
        case billingError
        case provisionalCredit
        case returnedPayment
        case disputeWon
        case disburse
        case annual
        case quarterly
        case monthly
        case fee
        case externalInterestEarned
        case other(String)
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.Create {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension LithicContracts3.V1.ManagementOperations.Request.Create {
    public enum OnClosedAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case useSuspense
        case other(String)
    }
}
