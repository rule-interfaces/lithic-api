public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Dispute {
    public struct Evidences: Sendable {
        package let contract: LithicContracts.API
        package let disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Dispute {
    public var evidences: Lithic.Path.V1.Dispute.Evidences { .init(contract: contract, disputeToken: disputeToken) }
}

extension Lithic.Path.V1.Dispute.Evidences {
    public func list(
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Disputes.Evidences.Reply.List {
        try await self.contract.v1.disputes.evidences.list(
            disputeToken: self.disputeToken,
            LithicContracts1.V1.Disputes.Evidences.Request.ListQuery(begin: begin, end: end, endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter)
        )
    }

    public func create(filename: String? = nil) async throws(Lithic.Failure) -> Lithic.DisputeEvidence {
        try await self.contract.v1.disputes.evidences.create(disputeToken: self.disputeToken, LithicContracts1.V1.Disputes.Evidences.Request.Create(filename: filename))
    }
}
