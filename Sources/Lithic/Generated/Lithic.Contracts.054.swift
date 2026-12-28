public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Reports.Settlement {
    public struct NetworkTotal: Sendable {
        package let contract: LithicContracts.API
        package let token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Reports.Settlement {
    public func networkTotal(_ token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Reports.Settlement.NetworkTotal { .init(contract: contract, token: token) }
}

extension Lithic.Path.V1.Reports.Settlement.NetworkTotal {
    public func get() async throws(Lithic.Failure) -> Lithic.NetworkTotal { try await self.contract.v1.reports.settlement.networkTotals.get(token: self.token) }
}
