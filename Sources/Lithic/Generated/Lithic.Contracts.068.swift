public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct ReturnReversal: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var returnReversal: Lithic.Path.V1.Simulate.ReturnReversal { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.ReturnReversal {
    public func create(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.ReturnReversal.Reply.Create {
        try await self.contract.v1.simulate.returnReversal.create(LithicContracts2.V1.Simulate.ReturnReversal.Request.Create(token: token))
    }
}
