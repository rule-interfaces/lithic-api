public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lithic_Contracts_3
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct ManagementOperation: Sendable {
        package let contract: LithicContracts.API
        package let managementOperationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func managementOperation(_ managementOperationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.ManagementOperation {
        .init(contract: contract, managementOperationToken: managementOperationToken)
    }
}

extension Lithic.Path.V1.ManagementOperation {
    public func get() async throws(Lithic.Failure) -> Lithic.ManagementOperationTransaction {
        try await self.contract.v1.managementOperations.get(managementOperationToken: self.managementOperationToken)
    }

    public func reverse(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, memo: String? = nil) async throws(Lithic.Failure) -> Lithic.ManagementOperationTransaction {
        try await self.contract.v1.managementOperations.reverse(
            managementOperationToken: self.managementOperationToken,
            LithicContracts3.V1.ManagementOperations.Request.Reverse(effectiveDate: effectiveDate, memo: memo)
        )
    }
}
