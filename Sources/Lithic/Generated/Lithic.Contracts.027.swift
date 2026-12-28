public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct Disputes: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var disputes: Lithic.Path.V1.Disputes { .init(contract: contract) }
}

extension Lithic.Path.V1.Disputes {
    public func list(
        status: LithicContracts1.V1.Disputes.Request.ListQuery.Status? = nil,
        transactionTokens: Lithic.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Disputes.Reply.List {
        try await self.contract.v1.disputes.list(
            LithicContracts1.V1.Disputes.Request.ListQuery(
                status: status,
                transactionTokens: transactionTokens,
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        amount: Int64,
        reason: LithicContracts1.V1.Disputes.Request.Create.Reason,
        transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        customerFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        customerNote: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.DisputeV1 {
        try await self.contract.v1.disputes.create(
            LithicContracts1.V1.Disputes.Request.Create(amount: amount, reason: reason, transactionToken: transactionToken, customerFiledDate: customerFiledDate, customerNote: customerNote)
        )
    }
}
