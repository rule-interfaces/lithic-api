public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingEventDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var settlementSummaryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var settlementDetailsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, settlementSummaryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, settlementDetailsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.token = token
            self.settlementSummaryUrl = settlementSummaryUrl
            self.settlementDetailsUrl = settlementDetailsUrl
        }
    }
}
