public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HoldEvent: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: Lithic.HoldEvent.TypeValue
        public var result: Lithic.HoldEvent.Result
        public var detailedResults: [Lithic.HoldEvent.DetailedResults]
        public var amount: Int64
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var memo: String?
        public var settlingTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Lithic.HoldEvent.TypeValue,
            result: Lithic.HoldEvent.Result,
            detailedResults: [Lithic.HoldEvent.DetailedResults],
            amount: Int64,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            memo: String? = nil,
            settlingTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.token = token
            self.type = type
            self.result = result
            self.detailedResults = detailedResults
            self.amount = amount
            self.created = created
            self.memo = memo
            self.settlingTransactionToken = settlingTransactionToken
        }
    }
}

extension Lithic.HoldEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HOLD_INITIATED": .holdInitiated
            case "HOLD_VOIDED": .holdVoided
            case "HOLD_EXPIRED": .holdExpired
            case "HOLD_SETTLED": .holdSettled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .holdInitiated: "HOLD_INITIATED"
        case .holdVoided: "HOLD_VOIDED"
        case .holdExpired: "HOLD_EXPIRED"
        case .holdSettled: "HOLD_SETTLED"
        case .other(let value): value
        }
    }
}

extension Lithic.HoldEvent.Result {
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

extension Lithic.HoldEvent.DetailedResults {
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

extension Lithic.HoldEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case holdInitiated
        case holdVoided
        case holdExpired
        case holdSettled
        case other(String)
    }
}

extension Lithic.HoldEvent {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.HoldEvent {
    public enum DetailedResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case insufficientFunds
        case other(String)
    }
}
