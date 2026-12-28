public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimeRatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.InterestRate]
        public var hasMore: Bool

        public init(data: [Lithic.InterestRate], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenToBuy: Hashable, Sendable, JSON.Coded {
        public var openToBuy: Int64
        public var summary: Lithic.OpenToBuySummary

        public init(openToBuy: Int64, summary: Lithic.OpenToBuySummary) {
            self.openToBuy = openToBuy
            self.summary = summary
        }
    }
}
