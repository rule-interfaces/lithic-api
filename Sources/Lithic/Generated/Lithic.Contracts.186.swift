public import Coder
public import IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V2 {
    public struct Dispute: Sendable {
        package let contract: LithicContracts.API
        package let disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V2 {
    public func dispute(_ disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V2.Dispute { .init(contract: contract, disputeToken: disputeToken) }
}

extension Lithic.Path.V2.Dispute {
    public func get() async throws(Lithic.Failure) -> Lithic.Dispute { try await self.contract.v2.disputes.get(disputeToken: self.disputeToken) }
}
