public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public struct Files: Sendable {
        package let contract: LithicContracts.API
        package let caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public var files: Lithic.Path.V1.TransactionMonitoring.Case.Files { .init(contract: contract, caseToken: caseToken) }
}

extension Lithic.Path.V1.TransactionMonitoring.Case.Files {
    public func list(
        startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Reply.List {
        try await self.contract.v1.transactionMonitoring.casesValue.files.list(
            caseToken: self.caseToken,
            LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request.ListQuery(startingAfter: startingAfter, endingBefore: endingBefore, pageSize: pageSize)
        )
    }

    public func create(name: String) async throws(Lithic.Failure) -> Lithic.File {
        try await self.contract.v1.transactionMonitoring.casesValue.files.create(caseToken: self.caseToken, LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request.Create(name: name))
    }
}
