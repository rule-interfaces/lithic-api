public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct BookTransfers: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var bookTransfers: Lithic.Path.V1.BookTransfers { .init(contract: contract) }
}

extension Lithic.Path.V1.BookTransfers {
    public func list(
        category: LithicContracts2.V1.BookTransfers.Request.ListQuery.Category? = nil,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        result: LithicContracts2.V1.BookTransfers.Request.ListQuery.Result? = nil,
        status: LithicContracts2.V1.BookTransfers.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.BookTransfers.Reply.List {
        try await self.contract.v1.bookTransfers.list(
            LithicContracts2.V1.BookTransfers.Request.ListQuery(
                category: category,
                financialAccountToken: financialAccountToken,
                businessAccountToken: businessAccountToken,
                accountToken: accountToken,
                result: result,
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
        amount: Int64,
        category: LithicContracts2.V1.BookTransfers.Request.Create.Category,
        fromFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        subtype: String,
        toFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        type: LithicContracts2.V1.BookTransfers.Request.Create.TypeValue,
        memo: String? = nil,
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        externalId: String? = nil,
        onClosedAccount: LithicContracts2.V1.BookTransfers.Request.Create.OnClosedAccount? = nil,
        holdToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> Lithic.BookTransferTransaction {
        try await self.contract.v1.bookTransfers.create(
            LithicContracts2.V1.BookTransfers.Request.Create(
                amount: amount,
                category: category,
                fromFinancialAccountToken: fromFinancialAccountToken,
                subtype: subtype,
                toFinancialAccountToken: toFinancialAccountToken,
                type: type,
                memo: memo,
                token: token,
                externalId: externalId,
                onClosedAccount: onClosedAccount,
                holdToken: holdToken
            )
        )
    }
}
