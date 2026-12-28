public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_3
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct ManagementOperations: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var managementOperations: Lithic.Path.V1.ManagementOperations { .init(contract: contract) }
}

extension Lithic.Path.V1.ManagementOperations {
    public func list(
        category: LithicContracts3.V1.ManagementOperations.Request.ListQuery.Category? = nil,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: LithicContracts3.V1.ManagementOperations.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.ManagementOperationTransactionsResponse {
        try await self.contract.v1.managementOperations.list(
            LithicContracts3.V1.ManagementOperations.Request.ListQuery(
                category: category,
                financialAccountToken: financialAccountToken,
                businessAccountToken: businessAccountToken,
                status: status,
                begin: begin,
                endingBefore: endingBefore,
                end: end,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        category: LithicContracts3.V1.ManagementOperations.Request.Create.Category,
        eventType: LithicContracts3.V1.ManagementOperations.Request.Create.EventType,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        amount: Int64,
        effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        direction: LithicContracts3.V1.ManagementOperations.Request.Create.Direction,
        subtype: String? = nil,
        memo: String? = nil,
        userDefinedId: String? = nil,
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        onClosedAccount: LithicContracts3.V1.ManagementOperations.Request.Create.OnClosedAccount? = nil
    ) async throws(Lithic.Failure) -> Lithic.ManagementOperationTransaction {
        try await self.contract.v1.managementOperations.create(
            LithicContracts3.V1.ManagementOperations.Request.Create(
                category: category,
                eventType: eventType,
                financialAccountToken: financialAccountToken,
                amount: amount,
                effectiveDate: effectiveDate,
                direction: direction,
                subtype: subtype,
                memo: memo,
                userDefinedId: userDefinedId,
                token: token,
                onClosedAccount: onClosedAccount
            )
        )
    }
}
