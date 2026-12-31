public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct ThreeDsAuthenticationStep: Sendable {
        package let contract: LithicContracts.API
        package let threeDsAuthenticationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func threeDsAuthentication(_ threeDsAuthenticationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.ThreeDsAuthenticationStep {
        .init(contract: contract, threeDsAuthenticationToken: threeDsAuthenticationToken)
    }
}

extension Lithic.Path.V1.ThreeDsAuthenticationStep {
    public func get() async throws(Lithic.Failure) -> Lithic.Authentication { try await self.contract.v1.threeDsAuthentication.get(threeDsAuthenticationToken: self.threeDsAuthenticationToken) }
}
