public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct DigitalCardArtStep: Sendable {
        package let contract: LithicContracts.API
        package let digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func digitalCardArt(_ digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.DigitalCardArtStep {
        .init(contract: contract, digitalCardArtToken: digitalCardArtToken)
    }
}

extension Lithic.Path.V1.DigitalCardArtStep {
    public func get() async throws(Lithic.Failure) -> Lithic.DigitalCardArt { try await self.contract.v1.digitalCardArt.get(digitalCardArtToken: self.digitalCardArtToken) }
}
