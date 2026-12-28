public import Coder
public import IETF_RFC_3339
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Accounts: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var accounts: Lithic.Path.V1.Accounts { .init(contract: contract) }
}

extension Lithic.Path.V1.Accounts {
    public func list(
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Accounts.Reply.List {
        try await self.contract.v1.accounts.list(LithicContracts1.V1.Accounts.Request.ListQuery(begin: begin, end: end, endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter))
    }
}
