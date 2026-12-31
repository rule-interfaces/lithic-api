public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct Statements: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var statements: Lithic.Path.V1.FinancialAccount.Statements { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.Statements {
    public func list(
        begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil,
        includeInitialStatements: Bool? = nil
    ) async throws(Lithic.Failure) -> Lithic.StatementsResponse {
        try await self.contract.v1.financialAccounts.statements.list(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.Statements.Request.ListQuery(
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter,
                includeInitialStatements: includeInitialStatements
            )
        )
    }
}
