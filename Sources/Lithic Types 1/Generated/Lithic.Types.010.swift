public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardSpendLimits: Hashable, Sendable, JSON.Coded {
        public var availableSpendLimit: Lithic.CardSpendLimits.AvailableSpendLimit
        public var spendLimit: Lithic.CardSpendLimits.SpendLimit?
        public var spendVelocity: Lithic.CardSpendLimits.SpendVelocity?

        public init(availableSpendLimit: Lithic.CardSpendLimits.AvailableSpendLimit, spendLimit: Lithic.CardSpendLimits.SpendLimit? = nil, spendVelocity: Lithic.CardSpendLimits.SpendVelocity? = nil) {
            self.availableSpendLimit = availableSpendLimit
            self.spendLimit = spendLimit
            self.spendVelocity = spendVelocity
        }
    }
}

extension Lithic.CardSpendLimits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableSpendLimit: Hashable, Sendable, JSON.Coded {
        public var annually: Int64?
        public var forever: Int64?
        public var monthly: Int64?

        public init(annually: Int64? = nil, forever: Int64? = nil, monthly: Int64? = nil) {
            self.annually = annually
            self.forever = forever
            self.monthly = monthly
        }
    }
}

extension Lithic.CardSpendLimits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendLimit: Hashable, Sendable, JSON.Coded {
        public var annually: Int64?
        public var forever: Int64?
        public var monthly: Int64?

        public init(annually: Int64? = nil, forever: Int64? = nil, monthly: Int64? = nil) {
            self.annually = annually
            self.forever = forever
            self.monthly = monthly
        }
    }
}

extension Lithic.CardSpendLimits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendVelocity: Hashable, Sendable, JSON.Coded {
        public var annually: Int64?
        public var forever: Int64?
        public var monthly: Int64?

        public init(annually: Int64? = nil, forever: Int64? = nil, monthly: Int64? = nil) {
            self.annually = annually
            self.forever = forever
            self.monthly = monthly
        }
    }
}
