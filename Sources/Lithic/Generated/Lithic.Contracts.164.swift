public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Hold: Sendable {
        package let contract: LithicContracts.API
        package let holdToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func hold(_ holdToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Hold { .init(contract: contract, holdToken: holdToken) }
}

extension Lithic.Path.V1.Hold {
    public func get() async throws(Lithic.Failure) -> Lithic.HoldTransaction { try await self.contract.v1.holds.get(holdToken: self.holdToken) }

    public func void(memo: String? = nil) async throws(Lithic.Failure) -> Lithic.HoldTransaction {
        try await self.contract.v1.holds.void(holdToken: self.holdToken, LithicContracts2.V1.Holds.Request.Void(memo: memo))
    }
}
