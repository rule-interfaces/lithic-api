public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public struct Cards: Sendable {
        package let contract: LithicContracts.API
        package let caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public var cards: Lithic.Path.V1.TransactionMonitoring.Case.Cards { .init(contract: contract, caseToken: caseToken) }
}

extension Lithic.Path.V1.TransactionMonitoring.Case.Cards {
    public func list() async throws(Lithic.Failure) -> [Lithic.CaseCard] { try await self.contract.v1.transactionMonitoring.casesValue.cards.list(caseToken: self.caseToken) }
}
