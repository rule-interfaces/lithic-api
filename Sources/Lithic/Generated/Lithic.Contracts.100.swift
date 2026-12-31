public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Transfer: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var transfer: Lithic.Path.V1.Transfer { .init(contract: contract) }
}

extension Lithic.Path.V1.Transfer {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        amount: Int64,
        from: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        to: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        memo: String? = nil,
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> Lithic.Transfer {
        try await self.contract.v1.transfer.create(LithicContracts2.V1.Transfer.Request.Create(amount: amount, from: from, to: to, memo: memo, token: token))
    }
}
