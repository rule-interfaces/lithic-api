public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public struct Activity: Sendable {
        package let contract: LithicContracts.API
        package let caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public var activity: Lithic.Path.V1.TransactionMonitoring.Case.Activity { .init(contract: contract, caseToken: caseToken) }
}

extension Lithic.Path.V1.TransactionMonitoring.Case.Activity {
    public func list(
        startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Reply.List {
        try await self.contract.v1.transactionMonitoring.casesValue.activity.list(
            caseToken: self.caseToken,
            LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Request.ListQuery(startingAfter: startingAfter, endingBefore: endingBefore, pageSize: pageSize)
        )
    }
}
