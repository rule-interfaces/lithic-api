public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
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

extension LithicContracts2.V1.Simulate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var receipt: LithicContracts2.V1.Simulate.Payments.Receipt { get }
            var release: LithicContracts2.V1.Simulate.Payments.Release { get }
            var `return`: LithicContracts2.V1.Simulate.Payments.Return { get }
            func action(
                paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.Simulate.Payments.Request.Action
            ) async throws(Lithic.Failure) -> Lithic.SimulatePaymentResponse
        }
    }
}

extension LithicContracts2.V1.Simulate.Payments: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.Payments.Action: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/payments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "action"
        HTTP.Body.json(LithicContracts2.V1.Simulate.Payments.Request.Action.self)
    }
}

extension LithicContracts2.V1.Simulate.Payments {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var eventType: LithicContracts2.V1.Simulate.Payments.Request.Action.EventType
        public var returnReasonCode: String?
        public var declineReason: LithicContracts2.V1.Simulate.Payments.Request.Action.DeclineReason?
        public var returnAddenda: String?
        public var dateOfDeath: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            eventType: LithicContracts2.V1.Simulate.Payments.Request.Action.EventType,
            returnReasonCode: String? = nil,
            declineReason: LithicContracts2.V1.Simulate.Payments.Request.Action.DeclineReason? = nil,
            returnAddenda: String? = nil,
            dateOfDeath: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.eventType = eventType
            self.returnReasonCode = returnReasonCode
            self.declineReason = declineReason
            self.returnAddenda = returnAddenda
            self.dateOfDeath = dateOfDeath
        }
    }
}

extension LithicContracts2.V1.Simulate.Payments.Request.Action.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH_ORIGINATION_REVIEWED": .achOriginationReviewed
            case "ACH_ORIGINATION_SUBMITTED": .achOriginationSubmitted
            case "ACH_ORIGINATION_RELEASED": .achOriginationReleased
            case "ACH_ORIGINATION_PROCESSED": .achOriginationProcessed
            case "ACH_ORIGINATION_SETTLED": .achOriginationSettled
            case "ACH_RECEIPT_SETTLED": .achReceiptSettled
            case "ACH_RECEIPT_RELEASED": .achReceiptReleased
            case "ACH_RECEIPT_RELEASED_EARLY": .achReceiptReleasedEarly
            case "ACH_RETURN_INITIATED": .achReturnInitiated
            case "ACH_RETURN_PROCESSED": .achReturnProcessed
            case "ACH_RETURN_SETTLED": .achReturnSettled
            case "STABLECOIN_REVIEWED": .stablecoinReviewed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achOriginationReviewed: "ACH_ORIGINATION_REVIEWED"
        case .achOriginationSubmitted: "ACH_ORIGINATION_SUBMITTED"
        case .achOriginationReleased: "ACH_ORIGINATION_RELEASED"
        case .achOriginationProcessed: "ACH_ORIGINATION_PROCESSED"
        case .achOriginationSettled: "ACH_ORIGINATION_SETTLED"
        case .achReceiptSettled: "ACH_RECEIPT_SETTLED"
        case .achReceiptReleased: "ACH_RECEIPT_RELEASED"
        case .achReceiptReleasedEarly: "ACH_RECEIPT_RELEASED_EARLY"
        case .achReturnInitiated: "ACH_RETURN_INITIATED"
        case .achReturnProcessed: "ACH_RETURN_PROCESSED"
        case .achReturnSettled: "ACH_RETURN_SETTLED"
        case .stablecoinReviewed: "STABLECOIN_REVIEWED"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.Payments.Request.Action.DeclineReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROGRAM_TRANSACTION_LIMIT_EXCEEDED": .programTransactionLimitExceeded
            case "PROGRAM_DAILY_LIMIT_EXCEEDED": .programDailyLimitExceeded
            case "PROGRAM_MONTHLY_LIMIT_EXCEEDED": .programMonthlyLimitExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .programTransactionLimitExceeded: "PROGRAM_TRANSACTION_LIMIT_EXCEEDED"
        case .programDailyLimitExceeded: "PROGRAM_DAILY_LIMIT_EXCEEDED"
        case .programMonthlyLimitExceeded: "PROGRAM_MONTHLY_LIMIT_EXCEEDED"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.Payments.Request.Action {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achOriginationReviewed
        case achOriginationSubmitted
        case achOriginationReleased
        case achOriginationProcessed
        case achOriginationSettled
        case achReceiptSettled
        case achReceiptReleased
        case achReceiptReleasedEarly
        case achReturnInitiated
        case achReturnProcessed
        case achReturnSettled
        case stablecoinReviewed
        case other(String)
    }
}

extension LithicContracts2.V1.Simulate.Payments.Request.Action {
    public enum DeclineReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case programTransactionLimitExceeded
        case programDailyLimitExceeded
        case programMonthlyLimitExceeded
        case other(String)
    }
}
