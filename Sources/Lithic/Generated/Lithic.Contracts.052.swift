public import Coder
public import IETF_RFC_3339
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Reports.Settlement {
    public struct DetailsStep: Sendable {
        package let contract: LithicContracts.API
        package let reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    }
}

extension Lithic.Path.V1.Reports.Settlement {
    public func details(_ reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) -> Lithic.Path.V1.Reports.Settlement.DetailsStep { .init(contract: contract, reportDate: reportDate) }
}

extension Lithic.Path.V1.Reports.Settlement.DetailsStep {
    public func list(endingBefore: String? = nil, pageSize: Int64? = nil, startingAfter: String? = nil) async throws(Lithic.Failure) -> LithicContracts2.V1.Reports.Settlement.Details.Reply.List {
        try await self.contract.v1.reports.settlement.details.list(
            reportDate: self.reportDate,
            LithicContracts2.V1.Reports.Settlement.Details.Request.ListQuery(endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter)
        )
    }
}
