public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct AccountActivity: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var accountActivity: Lithic.Path.V1.AccountActivity { .init(contract: contract) }
}

extension Lithic.Path.V1.AccountActivity {
    public func list(
        status: LithicContracts2.V1.AccountActivity.Request.ListQuery.Status? = nil,
        result: LithicContracts2.V1.AccountActivity.Request.ListQuery.Result? = nil,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        category: LithicContracts2.V1.AccountActivity.Request.ListQuery.Category? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.BaseTransactionsResponse {
        try await self.contract.v1.accountActivity.list(
            LithicContracts2.V1.AccountActivity.Request.ListQuery(
                status: status,
                result: result,
                financialAccountToken: financialAccountToken,
                businessAccountToken: businessAccountToken,
                accountToken: accountToken,
                category: category,
                begin: begin,
                endingBefore: endingBefore,
                end: end,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }
}
