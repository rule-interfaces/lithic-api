public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialEventData: Hashable, Sendable, JSON.Coded {
        public var stage: Lithic.FinancialEventData.Stage
        public var amount: Int64
        public var polarity: Lithic.FinancialEventData.Polarity

        public init(stage: Lithic.FinancialEventData.Stage, amount: Int64, polarity: Lithic.FinancialEventData.Polarity) {
            self.stage = stage
            self.amount = amount
            self.polarity = polarity
        }
    }
}

extension Lithic.FinancialEventData.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHARGEBACK": .chargeback
            case "REPRESENTMENT": .representment
            case "FINAL_CHARGEBACK": .finalChargeback
            case "PREARBITRATION": .prearbitration
            case "ARBITRATION": .arbitration
            case "COLLABORATION": .collaboration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargeback: "CHARGEBACK"
        case .representment: "REPRESENTMENT"
        case .finalChargeback: "FINAL_CHARGEBACK"
        case .prearbitration: "PREARBITRATION"
        case .arbitration: "ARBITRATION"
        case .collaboration: "COLLABORATION"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialEventData.Polarity {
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

extension Lithic.FinancialEventData {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargeback
        case representment
        case finalChargeback
        case prearbitration
        case arbitration
        case collaboration
        case other(String)
    }
}

extension Lithic.FinancialEventData {
    public enum Polarity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}
