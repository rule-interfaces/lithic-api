public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Reports.Settlement {
    public struct NetworkTotals: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Reports.Settlement {
    public var networkTotals: Lithic.Path.V1.Reports.Settlement.NetworkTotals { .init(contract: contract) }
}

extension Lithic.Path.V1.Reports.Settlement.NetworkTotals {
    public func list(
        reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        reportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        reportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        networkReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        networkReportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        networkReportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        lithicReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        lithicReportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        lithicReportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        network: LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery.Network? = nil,
        institutionId: String? = nil,
        settlementInstitutionId: String? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> Lithic.NetworkTotalsList {
        try await self.contract.v1.reports.settlement.networkTotals.list(
            LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery(
                reportDate: reportDate,
                reportDateBegin: reportDateBegin,
                reportDateEnd: reportDateEnd,
                networkReportDate: networkReportDate,
                networkReportDateBegin: networkReportDateBegin,
                networkReportDateEnd: networkReportDateEnd,
                lithicReportDate: lithicReportDate,
                lithicReportDateBegin: lithicReportDateBegin,
                lithicReportDateEnd: lithicReportDateEnd,
                network: network,
                institutionId: institutionId,
                settlementInstitutionId: settlementInstitutionId,
                begin: begin,
                end: end,
                pageSize: pageSize,
                startingAfter: startingAfter,
                endingBefore: endingBefore
            )
        )
    }
}
