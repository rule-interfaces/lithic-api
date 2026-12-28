public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.TransactionMonitoring {
    public struct Case: Sendable {
        package let contract: LithicContracts.API
        package let caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.TransactionMonitoring {
    public func `case`(_ caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.TransactionMonitoring.Case { .init(contract: contract, caseToken: caseToken) }
}

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public func get() async throws(Lithic.Failure) -> Lithic.MonitoringCase { try await self.contract.v1.transactionMonitoring.casesValue.get(caseToken: self.caseToken) }

    public func update(
        status: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Status? = nil,
        title: String? = nil,
        assignee: String? = nil,
        resolution: String? = nil,
        resolutionNotes: String? = nil,
        tags: [String: String]? = nil,
        priority: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Priority? = nil,
        slaDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        actorToken: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.MonitoringCase {
        try await self.contract.v1.transactionMonitoring.casesValue.update(
            caseToken: self.caseToken,
            LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update(
                status: status,
                title: title,
                assignee: assignee,
                resolution: resolution,
                resolutionNotes: resolutionNotes,
                tags: tags,
                priority: priority,
                slaDeadline: slaDeadline,
                actorToken: actorToken
            )
        )
    }
}
