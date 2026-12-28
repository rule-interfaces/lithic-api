public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionEventAmounts: Hashable, Sendable, JSON.Coded {
        public var cardholder: Lithic.TransactionEventAmounts.Cardholder
        public var merchant: Lithic.TransactionEventAmounts.Merchant
        public var settlement: Lithic.TransactionEventAmounts.Settlement?

        public init(cardholder: Lithic.TransactionEventAmounts.Cardholder, merchant: Lithic.TransactionEventAmounts.Merchant, settlement: Lithic.TransactionEventAmounts.Settlement? = nil) {
            self.cardholder = cardholder
            self.merchant = merchant
            self.settlement = settlement
        }
    }
}

extension Lithic.TransactionEventAmounts {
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

extension Lithic.TransactionEventAmounts {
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

extension Lithic.TransactionEventAmounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settlement: Hashable, Sendable, JSON.Coded {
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
