public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceReportV2: Hashable, Sendable, JSON.Coded {
        public var authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var dailyStatistics: [Lithic.PerformanceReportV2.DailyStatistics]

        public init(
            authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dailyStatistics: [Lithic.PerformanceReportV2.DailyStatistics]
        ) {
            self.authRuleToken = authRuleToken
            self.begin = begin
            self.end = end
            self.dailyStatistics = dailyStatistics
        }
    }
}

extension Lithic.PerformanceReportV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyStatistics: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var versions: [Lithic.ReportStatsV2]

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, versions: [Lithic.ReportStatsV2]) {
            self.date = date
            self.versions = versions
        }
    }
}
