public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_3
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct ExternalPayments: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var externalPayments: Lithic.Path.V1.ExternalPayments { .init(contract: contract) }
}

extension Lithic.Path.V1.ExternalPayments {
    public func list(
        category: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Category? = nil,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        result: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Result? = nil,
        status: LithicContracts3.V1.ExternalPayments.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.ExternalPaymentsResponse {
        try await self.contract.v1.externalPayments.list(
            LithicContracts3.V1.ExternalPayments.Request.ListQuery(
                category: category,
                financialAccountToken: financialAccountToken,
                businessAccountToken: businessAccountToken,
                result: result,
                status: status,
                begin: begin,
                endingBefore: endingBefore,
                end: end,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        category: LithicContracts3.V1.ExternalPayments.Request.Create.Category,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        amount: Int64,
        effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        paymentType: LithicContracts3.V1.ExternalPayments.Request.Create.PaymentType,
        memo: String? = nil,
        userDefinedId: String? = nil,
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        progressTo: LithicContracts3.V1.ExternalPayments.Request.Create.ProgressTo? = nil
    ) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse {
        try await self.contract.v1.externalPayments.create(
            LithicContracts3.V1.ExternalPayments.Request.Create(
                category: category,
                financialAccountToken: financialAccountToken,
                amount: amount,
                effectiveDate: effectiveDate,
                paymentType: paymentType,
                memo: memo,
                userDefinedId: userDefinedId,
                token: token,
                progressTo: progressTo
            )
        )
    }
}
