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
    public struct ExternalPayments: ExternalPayments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts3.V1.ExternalPayments.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.ExternalPaymentsResponse
            func create(_ request: LithicContracts3.V1.ExternalPayments.Request.Create) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse
            func get(externalPaymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse
            func settle(
                externalPaymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts3.V1.ExternalPayments.Request.Settle
            ) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse
            func release(
                externalPaymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts3.V1.ExternalPayments.Request.Release
            ) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse
            func cancel(
                externalPaymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts3.V1.ExternalPayments.Request.Cancel
            ) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse
            func reverse(
                externalPaymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts3.V1.ExternalPayments.Request.Reverse
            ) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse
        }
    }
}

extension LithicContracts3.V1.ExternalPayments: HTTP.Interface {}

extension LithicContracts3.V1.ExternalPayments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/external_payments"
        HTTP.Query.form(LithicContracts3.V1.ExternalPayments.Request.ListQuery.self)
    }
}

extension LithicContracts3.V1.ExternalPayments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_payments"
        HTTP.Body.json(LithicContracts3.V1.ExternalPayments.Request.Create.self)
    }
}

extension LithicContracts3.V1.ExternalPayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/external_payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts3.V1.ExternalPayments.Settle: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "settle"
        HTTP.Body.json(LithicContracts3.V1.ExternalPayments.Request.Settle.self)
    }
}

extension LithicContracts3.V1.ExternalPayments.Release: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "release"
        HTTP.Body.json(LithicContracts3.V1.ExternalPayments.Request.Release.self)
    }
}

extension LithicContracts3.V1.ExternalPayments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
        HTTP.Body.json(LithicContracts3.V1.ExternalPayments.Request.Cancel.self)
    }
}

extension LithicContracts3.V1.ExternalPayments.Reverse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reverse"
        HTTP.Body.json(LithicContracts3.V1.ExternalPayments.Request.Reverse.self)
    }
}

extension LithicContracts3.V1.ExternalPayments {
    public enum Request {}
}

extension LithicContracts3.V1.ExternalPayments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var category: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Category?
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var result: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Result?
        public var status: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Status?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            category: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Category? = nil,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            result: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Result? = nil,
            status: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Status? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.category = category
            self.financialAccountToken = financialAccountToken
            self.businessAccountToken = businessAccountToken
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

extension LithicContracts3.V1.ExternalPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var category: LithicContracts3.V1.ExternalPayments.Request.Create.Category
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var amount: Int64
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var paymentType: LithicContracts3.V1.ExternalPayments.Request.Create.PaymentType
        public var memo: String?
        public var userDefinedId: String?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var progressTo: LithicContracts3.V1.ExternalPayments.Request.Create.ProgressTo?

        public init(
            category: LithicContracts3.V1.ExternalPayments.Request.Create.Category,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            amount: Int64,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            paymentType: LithicContracts3.V1.ExternalPayments.Request.Create.PaymentType,
            memo: String? = nil,
            userDefinedId: String? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            progressTo: LithicContracts3.V1.ExternalPayments.Request.Create.ProgressTo? = nil
        ) {
            self.category = category
            self.financialAccountToken = financialAccountToken
            self.amount = amount
            self.effectiveDate = effectiveDate
            self.paymentType = paymentType
            self.memo = memo
            self.userDefinedId = userDefinedId
            self.token = token
            self.progressTo = progressTo
        }
    }
}

extension LithicContracts3.V1.ExternalPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settle: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var memo: String?
        public var progressTo: LithicContracts3.V1.ExternalPayments.Request.Settle.ProgressTo?

        public init(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, memo: String? = nil, progressTo: LithicContracts3.V1.ExternalPayments.Request.Settle.ProgressTo? = nil) {
            self.effectiveDate = effectiveDate
            self.memo = memo
            self.progressTo = progressTo
        }
    }
}

extension LithicContracts3.V1.ExternalPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var memo: String?

        public init(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, memo: String? = nil) {
            self.effectiveDate = effectiveDate
            self.memo = memo
        }
    }
}

extension LithicContracts3.V1.ExternalPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var memo: String?

        public init(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, memo: String? = nil) {
            self.effectiveDate = effectiveDate
            self.memo = memo
        }
    }
}

extension LithicContracts3.V1.ExternalPayments.Request {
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

extension LithicContracts3.V1.ExternalPayments.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension LithicContracts3.V1.ExternalPayments.Request.ListQuery.Result {
    public var description: String { rawValue }
}

extension LithicContracts3.V1.ExternalPayments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts3.V1.ExternalPayments.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case externalWire = "EXTERNAL_WIRE"
        case externalAch = "EXTERNAL_ACH"
        case externalCheck = "EXTERNAL_CHECK"
        case externalFednow = "EXTERNAL_FEDNOW"
        case externalRtp = "EXTERNAL_RTP"
        case externalStablecoin = "EXTERNAL_STABLECOIN"
        case externalTransfer = "EXTERNAL_TRANSFER"
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.ListQuery {
    public enum Result: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case approved = "APPROVED"
        case declined = "DECLINED"
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case settled = "SETTLED"
        case declined = "DECLINED"
        case reversed = "REVERSED"
        case canceled = "CANCELED"
        case returned = "RETURNED"
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXTERNAL_WIRE": .externalWire
            case "EXTERNAL_ACH": .externalAch
            case "EXTERNAL_CHECK": .externalCheck
            case "EXTERNAL_FEDNOW": .externalFednow
            case "EXTERNAL_RTP": .externalRtp
            case "EXTERNAL_STABLECOIN": .externalStablecoin
            case "EXTERNAL_TRANSFER": .externalTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .externalWire: "EXTERNAL_WIRE"
        case .externalAch: "EXTERNAL_ACH"
        case .externalCheck: "EXTERNAL_CHECK"
        case .externalFednow: "EXTERNAL_FEDNOW"
        case .externalRtp: "EXTERNAL_RTP"
        case .externalStablecoin: "EXTERNAL_STABLECOIN"
        case .externalTransfer: "EXTERNAL_TRANSFER"
        case .other(let value): value
        }
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.Create.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEPOSIT": .deposit
            case "WITHDRAWAL": .withdrawal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deposit: "DEPOSIT"
        case .withdrawal: "WITHDRAWAL"
        case .other(let value): value
        }
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.Create.ProgressTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SETTLED": .settled
            case "RELEASED": .released
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .settled: "SETTLED"
        case .released: "RELEASED"
        case .other(let value): value
        }
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case externalWire
        case externalAch
        case externalCheck
        case externalFednow
        case externalRtp
        case externalStablecoin
        case externalTransfer
        case other(String)
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.Create {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deposit
        case withdrawal
        case other(String)
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.Create {
    public enum ProgressTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case settled
        case released
        case other(String)
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.Settle.ProgressTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SETTLED": .settled
            case "RELEASED": .released
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .settled: "SETTLED"
        case .released: "RELEASED"
        case .other(let value): value
        }
    }
}

extension LithicContracts3.V1.ExternalPayments.Request.Settle {
    public enum ProgressTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case settled
        case released
        case other(String)
    }
}
