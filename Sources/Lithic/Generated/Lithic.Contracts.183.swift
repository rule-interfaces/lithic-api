public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V2.AuthRule {
    public struct Report: Sendable {
        package let contract: LithicContracts.API
        package let authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V2.AuthRule {
    public var report: Lithic.Path.V2.AuthRule.Report { .init(contract: contract, authRuleToken: authRuleToken) }
}

extension Lithic.Path.V2.AuthRule.Report {
    public func get(begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) async throws(Lithic.Failure) -> Lithic.PerformanceReportV2 {
        try await self.contract.v2.authRules.report.get(authRuleToken: self.authRuleToken, LithicContracts.API.V2.AuthRules.Report.Request.GetQuery(begin: begin, end: end))
    }
}
