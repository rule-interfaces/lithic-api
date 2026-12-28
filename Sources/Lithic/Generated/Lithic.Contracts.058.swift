public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct AuthorizationAdvice: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var authorizationAdvice: Lithic.Path.V1.Simulate.AuthorizationAdvice { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.AuthorizationAdvice {
    public func create(amount: Int64, token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.AuthorizationAdvice.Reply.Create {
        try await self.contract.v1.simulate.authorizationAdvice.create(LithicContracts2.V1.Simulate.AuthorizationAdvice.Request.Create(amount: amount, token: token))
    }
}
