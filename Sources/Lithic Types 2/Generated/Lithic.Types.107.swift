public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VelocityLimitParameters: Hashable, Sendable, JSON.Coded {
        public var scope: Lithic.VelocityLimitParameters.Scope
        public var period: Lithic.VelocityLimitPeriod
        public var filters: Lithic.VelocityLimitFilters?
        public var limitAmount: Int64?
        public var limitCount: Int64?
        public var limitCashAmount: Int64?
        public var limitCashCount: Int64?

        public init(
            scope: Lithic.VelocityLimitParameters.Scope,
            period: Lithic.VelocityLimitPeriod,
            filters: Lithic.VelocityLimitFilters? = nil,
            limitAmount: Int64? = nil,
            limitCount: Int64? = nil,
            limitCashAmount: Int64? = nil,
            limitCashCount: Int64? = nil
        ) {
            self.scope = scope
            self.period = period
            self.filters = filters
            self.limitAmount = limitAmount
            self.limitCount = limitCount
            self.limitCashAmount = limitCashAmount
            self.limitCashCount = limitCashCount
        }
    }
}

extension Lithic.VelocityLimitParameters.Scope {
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

extension Lithic.VelocityLimitParameters {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case account
        case program
        case other(String)
    }
}
