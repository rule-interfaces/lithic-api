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
public import Lithic_Types_1
public import Lithic_Types_2

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var stablecoin: LithicContracts2.V1.Payments.Stablecoin { get }
            func list(_ query: LithicContracts2.V1.Payments.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts2.V1.Payments.Reply.List
            func create(_ request: LithicContracts2.V1.Payments.Request.Create) async throws(Lithic.Failure) -> Lithic.PostPaymentResponse
            func get(paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.PaymentTransaction
            func retry(paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts2.V1.Payments.Request.Retry) async throws(Lithic.Failure) -> Lithic.PostPaymentResponse
            func `return`(paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts2.V1.Payments.Request.Return) async throws(Lithic.Failure) -> Lithic.PaymentTransaction
        }
    }
}

extension LithicContracts2.V1.Payments: HTTP.Interface {}

extension LithicContracts2.V1.Payments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payments"
        HTTP.Query.form(LithicContracts2.V1.Payments.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.Payments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payments"
        HTTP.Body.json(LithicContracts2.V1.Payments.Request.Create.self)
    }
}

extension LithicContracts2.V1.Payments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.Payments.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "retry"
        HTTP.Body.json(LithicContracts2.V1.Payments.Request.Retry.self)
    }
}

extension LithicContracts2.V1.Payments.Return: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "return"
        HTTP.Body.json(LithicContracts2.V1.Payments.Request.Return.self)
    }
}

extension LithicContracts2.V1.Payments {
    public enum Request {}
}

extension LithicContracts2.V1.Payments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var result: LithicContracts2.V1.Payments.Request.ListQuery.Result?
        public var status: LithicContracts2.V1.Payments.Request.ListQuery.Status?
        public var category: LithicContracts2.V1.Payments.Request.ListQuery.Category?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            result: LithicContracts2.V1.Payments.Request.ListQuery.Result? = nil,
            status: LithicContracts2.V1.Payments.Request.ListQuery.Status? = nil,
            category: LithicContracts2.V1.Payments.Request.ListQuery.Category? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.financialAccountToken = financialAccountToken
            self.businessAccountToken = businessAccountToken
            self.accountToken = accountToken
            self.result = result
            self.status = status
            self.category = category
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts2.V1.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var method: LithicContracts2.V1.Payments.Request.Create.Method
        public var methodAttributes: Lithic.PaymentMethodRequestAttributes
        public var type: LithicContracts2.V1.Payments.Request.Create.TypeValue
        public var memo: String?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var userDefinedId: String?
        public var hold: LithicContracts2.V1.Payments.Request.Create.Hold?

        public init(
            amount: Int64,
            externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            method: LithicContracts2.V1.Payments.Request.Create.Method,
            methodAttributes: Lithic.PaymentMethodRequestAttributes,
            type: LithicContracts2.V1.Payments.Request.Create.TypeValue,
            memo: String? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            userDefinedId: String? = nil,
            hold: LithicContracts2.V1.Payments.Request.Create.Hold? = nil
        ) {
            self.amount = amount
            self.externalBankAccountToken = externalBankAccountToken
            self.financialAccountToken = financialAccountToken
            self.method = method
            self.methodAttributes = methodAttributes
            self.type = type
            self.memo = memo
            self.token = token
            self.userDefinedId = userDefinedId
            self.hold = hold
        }
    }
}

extension LithicContracts2.V1.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retry: Hashable, Sendable, JSON.Coded {
        public var method: LithicContracts2.V1.Payments.Request.Retry.Method?

        public init(method: LithicContracts2.V1.Payments.Request.Retry.Method? = nil) {
            self.method = method
        }
    }
}

extension LithicContracts2.V1.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Return: Hashable, Sendable, JSON.Coded {
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var returnReasonCode: String
        public var memo: String?
        public var addenda: String?
        public var dateOfDeath: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            returnReasonCode: String,
            memo: String? = nil,
            addenda: String? = nil,
            dateOfDeath: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.financialAccountToken = financialAccountToken
            self.returnReasonCode = returnReasonCode
            self.memo = memo
            self.addenda = addenda
            self.dateOfDeath = dateOfDeath
        }
    }
}

extension LithicContracts2.V1.Payments {
    public enum Reply {}
}

extension LithicContracts2.V1.Payments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.PaymentTransaction]
        public var hasMore: Bool

        public init(data: [Lithic.PaymentTransaction], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts2.V1.Payments.Request.ListQuery.Result {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.Payments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.Payments.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.Payments.Request.ListQuery {
    public enum Result: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case approved = "APPROVED"
        case declined = "DECLINED"
    }
}

extension LithicContracts2.V1.Payments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case declined = "DECLINED"
        case pending = "PENDING"
        case returned = "RETURNED"
        case reversed = "REVERSED"
        case settled = "SETTLED"
    }
}

extension LithicContracts2.V1.Payments.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach = "ACH"
        case stablecoin = "STABLECOIN"
    }
}

extension LithicContracts2.V1.Payments.Request.Create.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH_NEXT_DAY": .achNextDay
            case "ACH_SAME_DAY": .achSameDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achNextDay: "ACH_NEXT_DAY"
        case .achSameDay: "ACH_SAME_DAY"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Payments.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COLLECTION": .collection
            case "PAYMENT": .payment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .collection: "COLLECTION"
        case .payment: "PAYMENT"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Payments.Request.Create {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achNextDay
        case achSameDay
        case other(String)
    }
}

extension LithicContracts2.V1.Payments.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collection
        case payment
        case other(String)
    }
}

extension LithicContracts2.V1.Payments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hold: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.token = token
        }
    }
}

extension LithicContracts2.V1.Payments.Request.Retry.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH_NEXT_DAY": .achNextDay
            case "ACH_SAME_DAY": .achSameDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achNextDay: "ACH_NEXT_DAY"
        case .achSameDay: "ACH_SAME_DAY"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Payments.Request.Retry {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achNextDay
        case achSameDay
        case other(String)
    }
}
