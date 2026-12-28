public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSpendLimits: Hashable, Sendable, JSON.Coded {
        public var availableSpendLimit: Lithic.AccountSpendLimits.AvailableSpendLimit
        public var spendLimit: Lithic.AccountSpendLimits.SpendLimit?
        public var spendVelocity: Lithic.AccountSpendLimits.SpendVelocity?

        public init(
            availableSpendLimit: Lithic.AccountSpendLimits.AvailableSpendLimit,
            spendLimit: Lithic.AccountSpendLimits.SpendLimit? = nil,
            spendVelocity: Lithic.AccountSpendLimits.SpendVelocity? = nil
        ) {
            self.availableSpendLimit = availableSpendLimit
            self.spendLimit = spendLimit
            self.spendVelocity = spendVelocity
        }
    }
}

extension Lithic.AccountSpendLimits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableSpendLimit: Hashable, Sendable, JSON.Coded {
        public var daily: Int64?
        public var lifetime: Int64?
        public var monthly: Int64?

        public init(daily: Int64? = nil, lifetime: Int64? = nil, monthly: Int64? = nil) {
            self.daily = daily
            self.lifetime = lifetime
            self.monthly = monthly
        }
    }
}

extension Lithic.AccountSpendLimits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendLimit: Hashable, Sendable, JSON.Coded {
        public var daily: Int64?
        public var lifetime: Int64?
        public var monthly: Int64?

        public init(daily: Int64? = nil, lifetime: Int64? = nil, monthly: Int64? = nil) {
            self.daily = daily
            self.lifetime = lifetime
            self.monthly = monthly
        }
    }
}

extension Lithic.AccountSpendLimits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendVelocity: Hashable, Sendable, JSON.Coded {
        public var daily: Int64?
        public var lifetime: Int64?
        public var monthly: Int64?

        public init(daily: Int64? = nil, lifetime: Int64? = nil, monthly: Int64? = nil) {
            self.daily = daily
            self.lifetime = lifetime
            self.monthly = monthly
        }
    }
}
