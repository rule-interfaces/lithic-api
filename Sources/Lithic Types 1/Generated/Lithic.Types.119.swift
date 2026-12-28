public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardholderLiabilityEventData: Hashable, Sendable, JSON.Coded {
        public var action: Lithic.CardholderLiabilityEventData.Action
        public var amount: Int64
        public var reason: String?

        public init(action: Lithic.CardholderLiabilityEventData.Action, amount: Int64, reason: String? = nil) {
            self.action = action
            self.amount = amount
            self.reason = reason
        }
    }
}

extension Lithic.CardholderLiabilityEventData.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVISIONAL_CREDIT_GRANTED": .provisionalCreditGranted
            case "PROVISIONAL_CREDIT_REVERSED": .provisionalCreditReversed
            case "WRITTEN_OFF": .writtenOff
            case "WRITE_OFF_REVERSED": .writeOffReversed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisionalCreditGranted: "PROVISIONAL_CREDIT_GRANTED"
        case .provisionalCreditReversed: "PROVISIONAL_CREDIT_REVERSED"
        case .writtenOff: "WRITTEN_OFF"
        case .writeOffReversed: "WRITE_OFF_REVERSED"
        case .other(let value): value
        }
    }
}

extension Lithic.CardholderLiabilityEventData {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisionalCreditGranted
        case provisionalCreditReversed
        case writtenOff
        case writeOffReversed
        case other(String)
    }
}
