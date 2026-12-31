public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public struct Comment: Sendable {
        package let contract: LithicContracts.API
        package let caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let commentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public func comment(_ commentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.TransactionMonitoring.Case.Comment {
        .init(contract: contract, caseToken: caseToken, commentToken: commentToken)
    }
}

extension Lithic.Path.V1.TransactionMonitoring.Case.Comment {
    public func update(comment: String, actorToken: String? = nil) async throws(Lithic.Failure) -> Lithic.CaseActivity {
        try await self.contract.v1.transactionMonitoring.casesValue.comments.update(
            caseToken: self.caseToken,
            commentToken: self.commentToken,
            LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request.Update(comment: comment, actorToken: actorToken)
        )
    }

    public func delete() async throws(Lithic.Failure) { try await self.contract.v1.transactionMonitoring.casesValue.comments.delete(caseToken: self.caseToken, commentToken: self.commentToken) }
}
