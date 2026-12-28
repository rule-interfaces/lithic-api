public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionAmounts: Hashable, Sendable, JSON.Coded {
        public var cardholder: Lithic.TransactionAmounts.Cardholder
        public var hold: Lithic.TransactionAmounts.Hold
        public var merchant: Lithic.TransactionAmounts.Merchant
        public var settlement: Lithic.TransactionAmounts.Settlement

        public init(
            cardholder: Lithic.TransactionAmounts.Cardholder,
            hold: Lithic.TransactionAmounts.Hold,
            merchant: Lithic.TransactionAmounts.Merchant,
            settlement: Lithic.TransactionAmounts.Settlement
        ) {
            self.cardholder = cardholder
            self.hold = hold
            self.merchant = merchant
            self.settlement = settlement
        }
    }
}

extension Lithic.TransactionAmounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cardholder: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var conversionRate: String
        public var currency: String

        public init(amount: Int64, conversionRate: String, currency: String) {
            self.amount = amount
            self.conversionRate = conversionRate
            self.currency = currency
        }
    }
}

extension Lithic.TransactionAmounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hold: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: String

        public init(amount: Int64, currency: String) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension Lithic.TransactionAmounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: String

        public init(amount: Int64, currency: String) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension Lithic.TransactionAmounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settlement: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: String

        public init(amount: Int64, currency: String) {
            self.amount = amount
            self.currency = currency
        }
    }
}
