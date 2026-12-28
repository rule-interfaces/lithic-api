public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountStanding: Hashable, Sendable, JSON.Coded {
        public var periodState: Lithic.AccountStanding.PeriodState
        public var periodNumber: Int64
        public var consecutiveMinimumPaymentsMade: Int64
        public var consecutiveMinimumPaymentsMissed: Int64
        public var consecutiveFullPaymentsMade: Int64
        public var daysPastDue: Int64
        public var hasGrace: Bool
        public var financialAccountState: Lithic.FinancialAccountState

        public init(
            periodState: Lithic.AccountStanding.PeriodState,
            periodNumber: Int64,
            consecutiveMinimumPaymentsMade: Int64,
            consecutiveMinimumPaymentsMissed: Int64,
            consecutiveFullPaymentsMade: Int64,
            daysPastDue: Int64,
            hasGrace: Bool,
            financialAccountState: Lithic.FinancialAccountState
        ) {
            self.periodState = periodState
            self.periodNumber = periodNumber
            self.consecutiveMinimumPaymentsMade = consecutiveMinimumPaymentsMade
            self.consecutiveMinimumPaymentsMissed = consecutiveMinimumPaymentsMissed
            self.consecutiveFullPaymentsMade = consecutiveFullPaymentsMade
            self.daysPastDue = daysPastDue
            self.hasGrace = hasGrace
            self.financialAccountState = financialAccountState
        }
    }
}

extension Lithic.AccountStanding.PeriodState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "PROMO": .promo
            case "PENALTY": .penalty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .promo: "PROMO"
        case .penalty: "PENALTY"
        case .other(let value): value
        }
    }
}

extension Lithic.AccountStanding {
    public enum PeriodState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case promo
        case penalty
        case other(String)
    }
}
