public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public struct File: Sendable {
        package let contract: LithicContracts.API
        package let caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let fileToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.TransactionMonitoring.Case {
    public func file(_ fileToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.TransactionMonitoring.Case.File { .init(contract: contract, caseToken: caseToken, fileToken: fileToken) }
}

extension Lithic.Path.V1.TransactionMonitoring.Case.File {
    public func get() async throws(Lithic.Failure) -> Lithic.File { try await self.contract.v1.transactionMonitoring.casesValue.files.get(caseToken: self.caseToken, fileToken: self.fileToken) }

    public func delete() async throws(Lithic.Failure) { try await self.contract.v1.transactionMonitoring.casesValue.files.delete(caseToken: self.caseToken, fileToken: self.fileToken) }
}
