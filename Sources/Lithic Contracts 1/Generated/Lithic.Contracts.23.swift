public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_IETF_RFC_4122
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

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            var evidences: LithicContracts1.V1.Disputes.Evidences { get }
            func list(_ query: LithicContracts1.V1.Disputes.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.Disputes.Reply.List
            func create(_ request: LithicContracts1.V1.Disputes.Request.Create) async throws(Lithic.Failure) -> Lithic.DisputeV1
            func get(disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.DisputeV1
            func update(disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Disputes.Request.Update) async throws(Lithic.Failure) -> Lithic.DisputeV1
            func delete(disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.DisputeV1
        }
    }
}

extension LithicContracts1.V1.Disputes: HTTP.Interface {}

extension LithicContracts1.V1.Disputes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/disputes"
        HTTP.Query.form(LithicContracts1.V1.Disputes.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.Disputes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/disputes"
        HTTP.Body.json(LithicContracts1.V1.Disputes.Request.Create.self)
    }
}

extension LithicContracts1.V1.Disputes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/disputes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.Disputes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/disputes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts1.V1.Disputes.Request.Update.self)
    }
}

extension LithicContracts1.V1.Disputes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/disputes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.Disputes {
    public enum Request {}
}

extension LithicContracts1.V1.Disputes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: LithicContracts1.V1.Disputes.Request.ListQuery.Status?
        public var transactionTokens: Lithic.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            status: LithicContracts1.V1.Disputes.Request.ListQuery.Status? = nil,
            transactionTokens: Lithic.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.status = status
            self.transactionTokens = transactionTokens
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var reason: LithicContracts1.V1.Disputes.Request.Create.Reason
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var customerFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerNote: String?

        public init(
            amount: Int64,
            reason: LithicContracts1.V1.Disputes.Request.Create.Reason,
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            customerFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerNote: String? = nil
        ) {
            self.amount = amount
            self.reason = reason
            self.transactionToken = transactionToken
            self.customerFiledDate = customerFiledDate
            self.customerNote = customerNote
        }
    }
}

extension LithicContracts1.V1.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var customerFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerNote: String?
        public var reason: LithicContracts1.V1.Disputes.Request.Update.Reason?

        public init(
            amount: Int64? = nil,
            customerFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerNote: String? = nil,
            reason: LithicContracts1.V1.Disputes.Request.Update.Reason? = nil
        ) {
            self.amount = amount
            self.customerFiledDate = customerFiledDate
            self.customerNote = customerNote
            self.reason = reason
        }
    }
}

extension LithicContracts1.V1.Disputes {
    public enum Reply {}
}

extension LithicContracts1.V1.Disputes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.DisputeV1]
        public var hasMore: Bool

        public init(data: [Lithic.DisputeV1], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.Disputes.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.Disputes.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arbitration = "ARBITRATION"
        case caseClosed = "CASE_CLOSED"
        case caseWon = "CASE_WON"
        case new = "NEW"
        case pendingCustomer = "PENDING_CUSTOMER"
        case prearbitration = "PREARBITRATION"
        case representment = "REPRESENTMENT"
        case submitted = "SUBMITTED"
    }
}

extension LithicContracts1.V1.Disputes.Request.Create.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ATM_CASH_MISDISPENSE": .atmCashMisdispense
            case "CANCELLED": .cancelled
            case "DUPLICATED": .duplicated
            case "FRAUD_CARD_NOT_PRESENT": .fraudCardNotPresent
            case "FRAUD_CARD_PRESENT": .fraudCardPresent
            case "FRAUD_OTHER": .fraudOther
            case "GOODS_SERVICES_NOT_AS_DESCRIBED": .goodsServicesNotAsDescribed
            case "GOODS_SERVICES_NOT_RECEIVED": .goodsServicesNotReceived
            case "INCORRECT_AMOUNT": .incorrectAmount
            case "MISSING_AUTH": .missingAuth
            case "OTHER": .other
            case "PROCESSING_ERROR": .processingError
            case "RECURRING_TRANSACTION_NOT_CANCELLED": .recurringTransactionNotCancelled
            case "REFUND_NOT_PROCESSED": .refundNotProcessed
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmCashMisdispense: "ATM_CASH_MISDISPENSE"
        case .cancelled: "CANCELLED"
        case .duplicated: "DUPLICATED"
        case .fraudCardNotPresent: "FRAUD_CARD_NOT_PRESENT"
        case .fraudCardPresent: "FRAUD_CARD_PRESENT"
        case .fraudOther: "FRAUD_OTHER"
        case .goodsServicesNotAsDescribed: "GOODS_SERVICES_NOT_AS_DESCRIBED"
        case .goodsServicesNotReceived: "GOODS_SERVICES_NOT_RECEIVED"
        case .incorrectAmount: "INCORRECT_AMOUNT"
        case .missingAuth: "MISSING_AUTH"
        case .other: "OTHER"
        case .processingError: "PROCESSING_ERROR"
        case .recurringTransactionNotCancelled: "RECURRING_TRANSACTION_NOT_CANCELLED"
        case .refundNotProcessed: "REFUND_NOT_PROCESSED"
        case .otherValue(let value): value
        }
    }
}

extension LithicContracts1.V1.Disputes.Request.Create {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmCashMisdispense
        case cancelled
        case duplicated
        case fraudCardNotPresent
        case fraudCardPresent
        case fraudOther
        case goodsServicesNotAsDescribed
        case goodsServicesNotReceived
        case incorrectAmount
        case missingAuth
        case other
        case processingError
        case recurringTransactionNotCancelled
        case refundNotProcessed
        case otherValue(String)
    }
}

extension LithicContracts1.V1.Disputes.Request.Update.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ATM_CASH_MISDISPENSE": .atmCashMisdispense
            case "CANCELLED": .cancelled
            case "DUPLICATED": .duplicated
            case "FRAUD_CARD_NOT_PRESENT": .fraudCardNotPresent
            case "FRAUD_CARD_PRESENT": .fraudCardPresent
            case "FRAUD_OTHER": .fraudOther
            case "GOODS_SERVICES_NOT_AS_DESCRIBED": .goodsServicesNotAsDescribed
            case "GOODS_SERVICES_NOT_RECEIVED": .goodsServicesNotReceived
            case "INCORRECT_AMOUNT": .incorrectAmount
            case "MISSING_AUTH": .missingAuth
            case "OTHER": .other
            case "PROCESSING_ERROR": .processingError
            case "RECURRING_TRANSACTION_NOT_CANCELLED": .recurringTransactionNotCancelled
            case "REFUND_NOT_PROCESSED": .refundNotProcessed
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmCashMisdispense: "ATM_CASH_MISDISPENSE"
        case .cancelled: "CANCELLED"
        case .duplicated: "DUPLICATED"
        case .fraudCardNotPresent: "FRAUD_CARD_NOT_PRESENT"
        case .fraudCardPresent: "FRAUD_CARD_PRESENT"
        case .fraudOther: "FRAUD_OTHER"
        case .goodsServicesNotAsDescribed: "GOODS_SERVICES_NOT_AS_DESCRIBED"
        case .goodsServicesNotReceived: "GOODS_SERVICES_NOT_RECEIVED"
        case .incorrectAmount: "INCORRECT_AMOUNT"
        case .missingAuth: "MISSING_AUTH"
        case .other: "OTHER"
        case .processingError: "PROCESSING_ERROR"
        case .recurringTransactionNotCancelled: "RECURRING_TRANSACTION_NOT_CANCELLED"
        case .refundNotProcessed: "REFUND_NOT_PROCESSED"
        case .otherValue(let value): value
        }
    }
}

extension LithicContracts1.V1.Disputes.Request.Update {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmCashMisdispense
        case cancelled
        case duplicated
        case fraudCardNotPresent
        case fraudCardPresent
        case fraudOther
        case goodsServicesNotAsDescribed
        case goodsServicesNotReceived
        case incorrectAmount
        case missingAuth
        case other
        case processingError
        case recurringTransactionNotCancelled
        case refundNotProcessed
        case otherValue(String)
    }
}
