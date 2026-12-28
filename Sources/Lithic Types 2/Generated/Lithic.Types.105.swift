public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendFeatureState: Hashable, Sendable, JSON.Coded {
        public var scope: Lithic.SpendFeatureState.Scope
        public var period: Lithic.VelocityLimitPeriod
        public var filters: Lithic.VelocityLimitFilters
        public var value: Lithic.SpendFeatureState.Value

        public init(scope: Lithic.SpendFeatureState.Scope, period: Lithic.VelocityLimitPeriod, filters: Lithic.VelocityLimitFilters, value: Lithic.SpendFeatureState.Value) {
            self.scope = scope
            self.period = period
            self.filters = filters
            self.value = value
        }
    }
}

extension Lithic.SpendFeatureState.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ACCOUNT": .account
            case "PROGRAM": .program
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .account: "ACCOUNT"
        case .program: "PROGRAM"
        case .other(let value): value
        }
    }
}

extension Lithic.SpendFeatureState {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case account
        case program
        case other(String)
    }
}

extension Lithic.SpendFeatureState {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var count: Int64

        public init(amount: Int64, count: Int64) {
            self.amount = amount
            self.count = count
        }
    }
}
