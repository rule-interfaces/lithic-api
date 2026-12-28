public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoffDetails: Hashable, Sendable, JSON.Coded {
        public var minimumPaymentMonths: String
        public var minimumPaymentTotal: String
        public var payoffPeriodLengthMonths: Int64?
        public var payoffPeriodMonthlyPaymentAmount: Int64?
        public var payoffPeriodPaymentTotal: Int64?

        public init(
            minimumPaymentMonths: String,
            minimumPaymentTotal: String,
            payoffPeriodLengthMonths: Int64? = nil,
            payoffPeriodMonthlyPaymentAmount: Int64? = nil,
            payoffPeriodPaymentTotal: Int64? = nil
        ) {
            self.minimumPaymentMonths = minimumPaymentMonths
            self.minimumPaymentTotal = minimumPaymentTotal
            self.payoffPeriodLengthMonths = payoffPeriodLengthMonths
            self.payoffPeriodMonthlyPaymentAmount = payoffPeriodMonthlyPaymentAmount
            self.payoffPeriodPaymentTotal = payoffPeriodPaymentTotal
        }
    }
}
