public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.Card {
    public struct FinancialTransactions: Sendable {
        package let contract: LithicContracts.API
        package let cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Card {
    public var financialTransactions: Lithic.Path.V1.Card.FinancialTransactions { .init(contract: contract, cardToken: cardToken) }
}

extension Lithic.Path.V1.Card.FinancialTransactions {
    public func list(
        category: LithicContracts1.V1.Cards.FinancialTransactions.Request.ListQuery.Category? = nil,
        result: LithicContracts1.V1.Cards.FinancialTransactions.Request.ListQuery.Result? = nil,
        status: LithicContracts1.V1.Cards.FinancialTransactions.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Cards.FinancialTransactions.Reply.List {
        try await self.contract.v1.cards.financialTransactions.list(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.FinancialTransactions.Request.ListQuery(
                category: category,
                result: result,
                status: status,
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }
}
