public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct Clearing: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var clearing: Lithic.Path.V1.Simulate.Clearing { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.Clearing {
    public func create(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, amount: Int64? = nil) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.Clearing.Reply.Create {
        try await self.contract.v1.simulate.clearing.create(LithicContracts2.V1.Simulate.Clearing.Request.Create(token: token, amount: amount))
    }
}
