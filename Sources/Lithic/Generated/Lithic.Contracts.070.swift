public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct Void: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var void: Lithic.Path.V1.Simulate.Void { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.Void {
    public func create(
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        amount: Int64? = nil,
        type: LithicContracts2.V1.Simulate.Void.Request.Create.TypeValue? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.Void.Reply.Create {
        try await self.contract.v1.simulate.void.create(LithicContracts2.V1.Simulate.Void.Request.Create(token: token, amount: amount, type: type))
    }
}
