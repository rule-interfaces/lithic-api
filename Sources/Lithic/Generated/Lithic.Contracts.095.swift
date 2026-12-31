public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public struct Comments: Sendable {
        package let contract: LithicContracts.API
        package let caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public var comments: Lithic.Path.V1.TransactionMonitoring.Case.Comments { .init(contract: contract, caseToken: caseToken) }
}

extension Lithic.Path.V1.TransactionMonitoring.Case.Comments {
    public func create(comment: String, actorToken: String? = nil) async throws(Lithic.Failure) -> Lithic.CaseActivity {
        try await self.contract.v1.transactionMonitoring.casesValue.comments.create(
            caseToken: self.caseToken,
            LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request.Create(comment: comment, actorToken: actorToken)
        )
    }
}
