public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Simulate.Payments {
    public struct Receipt: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate.Payments {
    public var receipt: Lithic.Path.V1.Simulate.Payments.Receipt { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.Payments.Receipt {
    public func create(
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        receiptType: LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create.ReceiptType,
        amount: Int64,
        memo: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.SimulatePaymentResponse {
        try await self.contract.v1.simulate.payments.receipt.create(
            LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create(financialAccountToken: financialAccountToken, token: token, receiptType: receiptType, amount: amount, memo: memo)
        )
    }
}
