public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.TransactionMonitoring {
    public struct Cases: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.TransactionMonitoring {
    public var cases: Lithic.Path.V1.TransactionMonitoring.Cases { .init(contract: contract) }
}

extension Lithic.Path.V1.TransactionMonitoring.Cases {
    public func list(
        queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.Status? = nil,
        assignee: String? = nil,
        ruleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sortBy: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.SortBy? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.TransactionMonitoring.CasesValue.Reply.List {
        try await self.contract.v1.transactionMonitoring.casesValue.list(
            LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery(
                queueToken: queueToken,
                status: status,
                assignee: assignee,
                ruleToken: ruleToken,
                transactionToken: transactionToken,
                cardToken: cardToken,
                accountToken: accountToken,
                entityToken: entityToken,
                sortBy: sortBy,
                begin: begin,
                end: end,
                startingAfter: startingAfter,
                endingBefore: endingBefore,
                pageSize: pageSize
            )
        )
    }
}
