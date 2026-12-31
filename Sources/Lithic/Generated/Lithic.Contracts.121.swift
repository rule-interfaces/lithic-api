public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Card {
    public struct FinancialTransaction: Sendable {
        package let contract: LithicContracts.API
        package let cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let financialTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Card {
    public func financialTransaction(_ financialTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Card.FinancialTransaction {
        .init(contract: contract, cardToken: cardToken, financialTransactionToken: financialTransactionToken)
    }
}

extension Lithic.Path.V1.Card.FinancialTransaction {
    public func get() async throws(Lithic.Failure) -> Lithic.FinancialAccountTransaction {
        try await self.contract.v1.cards.financialTransactions.get(cardToken: self.cardToken, financialTransactionToken: self.financialTransactionToken)
    }
}
