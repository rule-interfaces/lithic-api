public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentEvent: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var result: Lithic.PaymentEvent.Result
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: Lithic.PaymentEvent.TypeValue
        public var detailedResults: [Lithic.PaymentEvent.DetailedResults]?
        public var externalId: String?

        public init(
            amount: Int64,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            result: Lithic.PaymentEvent.Result,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Lithic.PaymentEvent.TypeValue,
            detailedResults: [Lithic.PaymentEvent.DetailedResults]? = nil,
            externalId: String? = nil
        ) {
            self.amount = amount
            self.created = created
            self.result = result
            self.token = token
            self.type = type
            self.detailedResults = detailedResults
            self.externalId = externalId
        }
    }
}

extension Lithic.PaymentEvent.DetailedResults {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            case "FUNDS_INSUFFICIENT": .fundsInsufficient
            case "ACCOUNT_INVALID": .accountInvalid
            case "PROGRAM_TRANSACTION_LIMIT_EXCEEDED": .programTransactionLimitExceeded
            case "PROGRAM_DAILY_LIMIT_EXCEEDED": .programDailyLimitExceeded
            case "PROGRAM_MONTHLY_LIMIT_EXCEEDED": .programMonthlyLimitExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .fundsInsufficient: "FUNDS_INSUFFICIENT"
        case .accountInvalid: "ACCOUNT_INVALID"
        case .programTransactionLimitExceeded: "PROGRAM_TRANSACTION_LIMIT_EXCEEDED"
        case .programDailyLimitExceeded: "PROGRAM_DAILY_LIMIT_EXCEEDED"
        case .programMonthlyLimitExceeded: "PROGRAM_MONTHLY_LIMIT_EXCEEDED"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentEvent.Result {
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

extension Lithic.PaymentEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH_ORIGINATION_CANCELLED": .achOriginationCancelled
            case "ACH_ORIGINATION_INITIATED": .achOriginationInitiated
            case "ACH_ORIGINATION_PROCESSED": .achOriginationProcessed
            case "ACH_ORIGINATION_REJECTED": .achOriginationRejected
            case "ACH_ORIGINATION_RELEASED": .achOriginationReleased
            case "ACH_ORIGINATION_REVIEWED": .achOriginationReviewed
            case "ACH_ORIGINATION_SETTLED": .achOriginationSettled
            case "ACH_ORIGINATION_SUBMITTED": .achOriginationSubmitted
            case "ACH_RECEIPT_PROCESSED": .achReceiptProcessed
            case "ACH_RECEIPT_RELEASED": .achReceiptReleased
            case "ACH_RECEIPT_RELEASED_EARLY": .achReceiptReleasedEarly
            case "ACH_RECEIPT_SETTLED": .achReceiptSettled
            case "ACH_RETURN_INITIATED": .achReturnInitiated
            case "ACH_RETURN_PROCESSED": .achReturnProcessed
            case "ACH_RETURN_REJECTED": .achReturnRejected
            case "ACH_RETURN_SETTLED": .achReturnSettled
            case "WIRE_TRANSFER_INBOUND_RECEIVED": .wireTransferInboundReceived
            case "WIRE_TRANSFER_INBOUND_SETTLED": .wireTransferInboundSettled
            case "WIRE_TRANSFER_INBOUND_BLOCKED": .wireTransferInboundBlocked
            case "WIRE_RETURN_OUTBOUND_INITIATED": .wireReturnOutboundInitiated
            case "WIRE_RETURN_OUTBOUND_SENT": .wireReturnOutboundSent
            case "WIRE_RETURN_OUTBOUND_SETTLED": .wireReturnOutboundSettled
            case "WIRE_RETURN_OUTBOUND_REJECTED": .wireReturnOutboundRejected
            case "STABLECOIN_RECEIVED": .stablecoinReceived
            case "STABLECOIN_INITIATED": .stablecoinInitiated
            case "STABLECOIN_REVIEWED": .stablecoinReviewed
            case "STABLECOIN_SENT": .stablecoinSent
            case "STABLECOIN_SETTLED": .stablecoinSettled
            case "STABLECOIN_REJECTED": .stablecoinRejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achOriginationCancelled: "ACH_ORIGINATION_CANCELLED"
        case .achOriginationInitiated: "ACH_ORIGINATION_INITIATED"
        case .achOriginationProcessed: "ACH_ORIGINATION_PROCESSED"
        case .achOriginationRejected: "ACH_ORIGINATION_REJECTED"
        case .achOriginationReleased: "ACH_ORIGINATION_RELEASED"
        case .achOriginationReviewed: "ACH_ORIGINATION_REVIEWED"
        case .achOriginationSettled: "ACH_ORIGINATION_SETTLED"
        case .achOriginationSubmitted: "ACH_ORIGINATION_SUBMITTED"
        case .achReceiptProcessed: "ACH_RECEIPT_PROCESSED"
        case .achReceiptReleased: "ACH_RECEIPT_RELEASED"
        case .achReceiptReleasedEarly: "ACH_RECEIPT_RELEASED_EARLY"
        case .achReceiptSettled: "ACH_RECEIPT_SETTLED"
        case .achReturnInitiated: "ACH_RETURN_INITIATED"
        case .achReturnProcessed: "ACH_RETURN_PROCESSED"
        case .achReturnRejected: "ACH_RETURN_REJECTED"
        case .achReturnSettled: "ACH_RETURN_SETTLED"
        case .wireTransferInboundReceived: "WIRE_TRANSFER_INBOUND_RECEIVED"
        case .wireTransferInboundSettled: "WIRE_TRANSFER_INBOUND_SETTLED"
        case .wireTransferInboundBlocked: "WIRE_TRANSFER_INBOUND_BLOCKED"
        case .wireReturnOutboundInitiated: "WIRE_RETURN_OUTBOUND_INITIATED"
        case .wireReturnOutboundSent: "WIRE_RETURN_OUTBOUND_SENT"
        case .wireReturnOutboundSettled: "WIRE_RETURN_OUTBOUND_SETTLED"
        case .wireReturnOutboundRejected: "WIRE_RETURN_OUTBOUND_REJECTED"
        case .stablecoinReceived: "STABLECOIN_RECEIVED"
        case .stablecoinInitiated: "STABLECOIN_INITIATED"
        case .stablecoinReviewed: "STABLECOIN_REVIEWED"
        case .stablecoinSent: "STABLECOIN_SENT"
        case .stablecoinSettled: "STABLECOIN_SETTLED"
        case .stablecoinRejected: "STABLECOIN_REJECTED"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentEvent {
    public enum DetailedResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case fundsInsufficient
        case accountInvalid
        case programTransactionLimitExceeded
        case programDailyLimitExceeded
        case programMonthlyLimitExceeded
        case other(String)
    }
}

extension Lithic.PaymentEvent {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.PaymentEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achOriginationCancelled
        case achOriginationInitiated
        case achOriginationProcessed
        case achOriginationRejected
        case achOriginationReleased
        case achOriginationReviewed
        case achOriginationSettled
        case achOriginationSubmitted
        case achReceiptProcessed
        case achReceiptReleased
        case achReceiptReleasedEarly
        case achReceiptSettled
        case achReturnInitiated
        case achReturnProcessed
        case achReturnRejected
        case achReturnSettled
        case wireTransferInboundReceived
        case wireTransferInboundSettled
        case wireTransferInboundBlocked
        case wireReturnOutboundInitiated
        case wireReturnOutboundSent
        case wireReturnOutboundSettled
        case wireReturnOutboundRejected
        case stablecoinReceived
        case stablecoinInitiated
        case stablecoinReviewed
        case stablecoinSent
        case stablecoinSettled
        case stablecoinRejected
        case other(String)
    }
}
