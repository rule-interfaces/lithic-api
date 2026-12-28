public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balances: Hashable, Sendable, JSON.Coded {
        public var pastDue: Lithic.CategoryBalances
        public var due: Lithic.CategoryBalances
        public var pastStatementsDue: Lithic.CategoryBalances
        public var nextStatementDue: Lithic.CategoryBalances
        public var installments: Lithic.CategoryBalances?

        public init(
            pastDue: Lithic.CategoryBalances,
            due: Lithic.CategoryBalances,
            pastStatementsDue: Lithic.CategoryBalances,
            nextStatementDue: Lithic.CategoryBalances,
            installments: Lithic.CategoryBalances? = nil
        ) {
            self.pastDue = pastDue
            self.due = due
            self.pastStatementsDue = pastStatementsDue
            self.nextStatementDue = nextStatementDue
            self.installments = installments
        }
    }
}
