public import Coder
public import IETF_RFC_3339
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct TransferLimits: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var transferLimits: Lithic.Path.V1.TransferLimits { .init(contract: contract) }
}

extension Lithic.Path.V1.TransferLimits {
    public func list(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) async throws(Lithic.Failure) -> Lithic.TransferLimitsResponse {
        try await self.contract.v1.transferLimits.list(LithicContracts2.V1.TransferLimits.Request.ListQuery(date: date))
    }
}
