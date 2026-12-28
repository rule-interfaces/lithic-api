public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Payments: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var payments: Lithic.Path.V1.Payments { .init(contract: contract) }
}

extension Lithic.Path.V1.Payments {
    public func list(
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        result: LithicContracts2.V1.Payments.Request.ListQuery.Result? = nil,
        status: LithicContracts2.V1.Payments.Request.ListQuery.Status? = nil,
        category: LithicContracts2.V1.Payments.Request.ListQuery.Category? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.Payments.Reply.List {
        try await self.contract.v1.payments.list(
            LithicContracts2.V1.Payments.Request.ListQuery(
                financialAccountToken: financialAccountToken,
                businessAccountToken: businessAccountToken,
                accountToken: accountToken,
                result: result,
                status: status,
                category: category,
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        amount: Int64,
        externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        method: LithicContracts2.V1.Payments.Request.Create.Method,
        methodAttributes: Lithic.PaymentMethodRequestAttributes,
        type: LithicContracts2.V1.Payments.Request.Create.TypeValue,
        memo: String? = nil,
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        userDefinedId: String? = nil,
        hold: LithicContracts2.V1.Payments.Request.Create.Hold? = nil
    ) async throws(Lithic.Failure) -> Lithic.PostPaymentResponse {
        try await self.contract.v1.payments.create(
            LithicContracts2.V1.Payments.Request.Create(
                amount: amount,
                externalBankAccountToken: externalBankAccountToken,
                financialAccountToken: financialAccountToken,
                method: method,
                methodAttributes: methodAttributes,
                type: type,
                memo: memo,
                token: token,
                userDefinedId: userDefinedId,
                hold: hold
            )
        )
    }
}
