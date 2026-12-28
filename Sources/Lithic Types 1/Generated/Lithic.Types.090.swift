public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountTotals: Hashable, Sendable, JSON.Coded {
        public var grossSale: Int64?
        public var discount: Int64?
        public var netSale: Int64?

        public init(grossSale: Int64? = nil, discount: Int64? = nil, netSale: Int64? = nil) {
            self.grossSale = grossSale
            self.discount = discount
            self.netSale = netSale
        }
    }
}
