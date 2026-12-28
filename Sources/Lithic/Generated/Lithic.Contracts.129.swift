public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Dispute {
    public struct Evidence: Sendable {
        package let contract: LithicContracts.API
        package let disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let evidenceToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Dispute {
    public func evidence(_ evidenceToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Dispute.Evidence {
        .init(contract: contract, disputeToken: disputeToken, evidenceToken: evidenceToken)
    }
}

extension Lithic.Path.V1.Dispute.Evidence {
    public func get() async throws(Lithic.Failure) -> Lithic.DisputeEvidence { try await self.contract.v1.disputes.evidences.get(disputeToken: self.disputeToken, evidenceToken: self.evidenceToken) }

    public func delete() async throws(Lithic.Failure) -> Lithic.DisputeEvidence {
        try await self.contract.v1.disputes.evidences.delete(disputeToken: self.disputeToken, evidenceToken: self.evidenceToken)
    }
}
