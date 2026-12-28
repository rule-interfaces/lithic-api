public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct Dispute: Sendable {
        package let contract: LithicContracts.API
        package let disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func dispute(_ disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Dispute { .init(contract: contract, disputeToken: disputeToken) }
}

extension Lithic.Path.V1.Dispute {
    public func get() async throws(Lithic.Failure) -> Lithic.DisputeV1 { try await self.contract.v1.disputes.get(disputeToken: self.disputeToken) }

    public func update(
        amount: Int64? = nil,
        customerFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        customerNote: String? = nil,
        reason: LithicContracts1.V1.Disputes.Request.Update.Reason? = nil
    ) async throws(Lithic.Failure) -> Lithic.DisputeV1 {
        try await self.contract.v1.disputes.update(
            disputeToken: self.disputeToken,
            LithicContracts1.V1.Disputes.Request.Update(amount: amount, customerFiledDate: customerFiledDate, customerNote: customerNote, reason: reason)
        )
    }

    public func delete() async throws(Lithic.Failure) -> Lithic.DisputeV1 { try await self.contract.v1.disputes.delete(disputeToken: self.disputeToken) }
}
