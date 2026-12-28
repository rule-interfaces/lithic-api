public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalPaymentEvent: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var type: Lithic.ExternalPaymentEvent.TypeValue
        public var result: Lithic.ExternalPaymentEvent.Result
        public var detailedResults: [Lithic.ExternalPaymentEvent.DetailedResults]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memo: String
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(
            amount: Int64,
            type: Lithic.ExternalPaymentEvent.TypeValue,
            result: Lithic.ExternalPaymentEvent.Result,
            detailedResults: [Lithic.ExternalPaymentEvent.DetailedResults],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memo: String,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        ) {
            self.amount = amount
            self.type = type
            self.result = result
            self.detailedResults = detailedResults
            self.created = created
            self.token = token
            self.memo = memo
            self.effectiveDate = effectiveDate
        }
    }
}

extension Lithic.ExternalPaymentEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXTERNAL_WIRE_INITIATED": .externalWireInitiated
            case "EXTERNAL_WIRE_CANCELED": .externalWireCanceled
            case "EXTERNAL_WIRE_SETTLED": .externalWireSettled
            case "EXTERNAL_WIRE_REVERSED": .externalWireReversed
            case "EXTERNAL_WIRE_RELEASED": .externalWireReleased
            case "EXTERNAL_ACH_INITIATED": .externalAchInitiated
            case "EXTERNAL_ACH_CANCELED": .externalAchCanceled
            case "EXTERNAL_ACH_SETTLED": .externalAchSettled
            case "EXTERNAL_ACH_REVERSED": .externalAchReversed
            case "EXTERNAL_ACH_RELEASED": .externalAchReleased
            case "EXTERNAL_TRANSFER_INITIATED": .externalTransferInitiated
            case "EXTERNAL_TRANSFER_CANCELED": .externalTransferCanceled
            case "EXTERNAL_TRANSFER_SETTLED": .externalTransferSettled
            case "EXTERNAL_TRANSFER_REVERSED": .externalTransferReversed
            case "EXTERNAL_TRANSFER_RELEASED": .externalTransferReleased
            case "EXTERNAL_CHECK_INITIATED": .externalCheckInitiated
            case "EXTERNAL_CHECK_CANCELED": .externalCheckCanceled
            case "EXTERNAL_CHECK_SETTLED": .externalCheckSettled
            case "EXTERNAL_CHECK_REVERSED": .externalCheckReversed
            case "EXTERNAL_CHECK_RELEASED": .externalCheckReleased
            case "EXTERNAL_FEDNOW_INITIATED": .externalFednowInitiated
            case "EXTERNAL_FEDNOW_CANCELED": .externalFednowCanceled
            case "EXTERNAL_FEDNOW_SETTLED": .externalFednowSettled
            case "EXTERNAL_FEDNOW_REVERSED": .externalFednowReversed
            case "EXTERNAL_FEDNOW_RELEASED": .externalFednowReleased
            case "EXTERNAL_RTP_INITIATED": .externalRtpInitiated
            case "EXTERNAL_RTP_CANCELED": .externalRtpCanceled
            case "EXTERNAL_RTP_SETTLED": .externalRtpSettled
            case "EXTERNAL_RTP_REVERSED": .externalRtpReversed
            case "EXTERNAL_RTP_RELEASED": .externalRtpReleased
            case "EXTERNAL_STABLECOIN_INITIATED": .externalStablecoinInitiated
            case "EXTERNAL_STABLECOIN_CANCELED": .externalStablecoinCanceled
            case "EXTERNAL_STABLECOIN_SETTLED": .externalStablecoinSettled
            case "EXTERNAL_STABLECOIN_REVERSED": .externalStablecoinReversed
            case "EXTERNAL_STABLECOIN_RELEASED": .externalStablecoinReleased
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .externalWireInitiated: "EXTERNAL_WIRE_INITIATED"
        case .externalWireCanceled: "EXTERNAL_WIRE_CANCELED"
        case .externalWireSettled: "EXTERNAL_WIRE_SETTLED"
        case .externalWireReversed: "EXTERNAL_WIRE_REVERSED"
        case .externalWireReleased: "EXTERNAL_WIRE_RELEASED"
        case .externalAchInitiated: "EXTERNAL_ACH_INITIATED"
        case .externalAchCanceled: "EXTERNAL_ACH_CANCELED"
        case .externalAchSettled: "EXTERNAL_ACH_SETTLED"
        case .externalAchReversed: "EXTERNAL_ACH_REVERSED"
        case .externalAchReleased: "EXTERNAL_ACH_RELEASED"
        case .externalTransferInitiated: "EXTERNAL_TRANSFER_INITIATED"
        case .externalTransferCanceled: "EXTERNAL_TRANSFER_CANCELED"
        case .externalTransferSettled: "EXTERNAL_TRANSFER_SETTLED"
        case .externalTransferReversed: "EXTERNAL_TRANSFER_REVERSED"
        case .externalTransferReleased: "EXTERNAL_TRANSFER_RELEASED"
        case .externalCheckInitiated: "EXTERNAL_CHECK_INITIATED"
        case .externalCheckCanceled: "EXTERNAL_CHECK_CANCELED"
        case .externalCheckSettled: "EXTERNAL_CHECK_SETTLED"
        case .externalCheckReversed: "EXTERNAL_CHECK_REVERSED"
        case .externalCheckReleased: "EXTERNAL_CHECK_RELEASED"
        case .externalFednowInitiated: "EXTERNAL_FEDNOW_INITIATED"
        case .externalFednowCanceled: "EXTERNAL_FEDNOW_CANCELED"
        case .externalFednowSettled: "EXTERNAL_FEDNOW_SETTLED"
        case .externalFednowReversed: "EXTERNAL_FEDNOW_REVERSED"
        case .externalFednowReleased: "EXTERNAL_FEDNOW_RELEASED"
        case .externalRtpInitiated: "EXTERNAL_RTP_INITIATED"
        case .externalRtpCanceled: "EXTERNAL_RTP_CANCELED"
        case .externalRtpSettled: "EXTERNAL_RTP_SETTLED"
        case .externalRtpReversed: "EXTERNAL_RTP_REVERSED"
        case .externalRtpReleased: "EXTERNAL_RTP_RELEASED"
        case .externalStablecoinInitiated: "EXTERNAL_STABLECOIN_INITIATED"
        case .externalStablecoinCanceled: "EXTERNAL_STABLECOIN_CANCELED"
        case .externalStablecoinSettled: "EXTERNAL_STABLECOIN_SETTLED"
        case .externalStablecoinReversed: "EXTERNAL_STABLECOIN_REVERSED"
        case .externalStablecoinReleased: "EXTERNAL_STABLECOIN_RELEASED"
        case .other(let value): value
        }
    }
}

extension Lithic.ExternalPaymentEvent.Result {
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

extension Lithic.ExternalPaymentEvent.DetailedResults {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "INSUFFICIENT_FUNDS": .insufficientFunds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .insufficientFunds: "INSUFFICIENT_FUNDS"
        case .other(let value): value
        }
    }
}

extension Lithic.ExternalPaymentEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case externalWireInitiated
        case externalWireCanceled
        case externalWireSettled
        case externalWireReversed
        case externalWireReleased
        case externalAchInitiated
        case externalAchCanceled
        case externalAchSettled
        case externalAchReversed
        case externalAchReleased
        case externalTransferInitiated
        case externalTransferCanceled
        case externalTransferSettled
        case externalTransferReversed
        case externalTransferReleased
        case externalCheckInitiated
        case externalCheckCanceled
        case externalCheckSettled
        case externalCheckReversed
        case externalCheckReleased
        case externalFednowInitiated
        case externalFednowCanceled
        case externalFednowSettled
        case externalFednowReversed
        case externalFednowReleased
        case externalRtpInitiated
        case externalRtpCanceled
        case externalRtpSettled
        case externalRtpReversed
        case externalRtpReleased
        case externalStablecoinInitiated
        case externalStablecoinCanceled
        case externalStablecoinSettled
        case externalStablecoinReversed
        case externalStablecoinReleased
        case other(String)
    }
}

extension Lithic.ExternalPaymentEvent {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.ExternalPaymentEvent {
    public enum DetailedResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case insufficientFunds
        case other(String)
    }
}
