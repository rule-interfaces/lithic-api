public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItem: Hashable, Sendable, JSON.Coded {
        public var productCode: String?
        public var description: String?
        public var quantity: String?
        public var amount: String?
        public var unitAmount: String?
        public var totalAmount: String?

        public init(productCode: String? = nil, description: String? = nil, quantity: String? = nil, amount: String? = nil, unitAmount: String? = nil, totalAmount: String? = nil) {
            self.productCode = productCode
            self.description = description
            self.quantity = quantity
            self.amount = amount
            self.unitAmount = unitAmount
            self.totalAmount = totalAmount
        }
    }
}
