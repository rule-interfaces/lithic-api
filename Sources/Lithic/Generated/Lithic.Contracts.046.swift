public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Payments {
    public struct Stablecoin: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Payments {
    public var stablecoin: Lithic.Path.V1.Payments.Stablecoin { .init(contract: contract) }
}

extension Lithic.Path.V1.Payments.Stablecoin {
    public func create(
        amount: Int64,
        blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        hold: LithicContracts2.V1.Payments.Stablecoin.Request.Create.Hold? = nil,
        memo: String? = nil,
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> Lithic.PostPaymentResponse {
        try await self.contract.v1.payments.stablecoin.create(
            LithicContracts2.V1.Payments.Stablecoin.Request.Create(
                amount: amount,
                blockchainRecipientToken: blockchainRecipientToken,
                financialAccountToken: financialAccountToken,
                hold: hold,
                memo: memo,
                token: token
            )
        )
    }
}
