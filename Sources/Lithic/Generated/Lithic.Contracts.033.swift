public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Transactions: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var transactions: Lithic.Path.V1.Transactions { .init(contract: contract) }
}

extension Lithic.Path.V1.Transactions {
    public func list(
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        result: LithicContracts1.V1.Transactions.Request.ListQuery.Result? = nil,
        status: LithicContracts1.V1.Transactions.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.ListTransactionsResponse {
        try await self.contract.v1.transactions.list(
            LithicContracts1.V1.Transactions.Request.ListQuery(
                accountToken: accountToken,
                cardToken: cardToken,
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
