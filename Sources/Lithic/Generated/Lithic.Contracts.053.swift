public import Coder
public import IETF_RFC_3339
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Reports.Settlement {
    public struct SummaryStep: Sendable {
        package let contract: LithicContracts.API
        package let reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    }
}

extension Lithic.Path.V1.Reports.Settlement {
    public func summary(_ reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) -> Lithic.Path.V1.Reports.Settlement.SummaryStep { .init(contract: contract, reportDate: reportDate) }
}

extension Lithic.Path.V1.Reports.Settlement.SummaryStep {
    public func get() async throws(Lithic.Failure) -> Lithic.SettlementReport { try await self.contract.v1.reports.settlement.summary.get(reportDate: self.reportDate) }
}
