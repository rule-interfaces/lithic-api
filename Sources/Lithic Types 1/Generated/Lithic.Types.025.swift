public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TierScheduleEntry: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var creditProductToken: String
        public var tierName: String?
        public var tierRates: JSON?
        public var penaltyRates: JSON?

        public init(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, creditProductToken: String, tierName: String? = nil, tierRates: JSON? = nil, penaltyRates: JSON? = nil) {
            self.effectiveDate = effectiveDate
            self.creditProductToken = creditProductToken
            self.tierName = tierName
            self.tierRates = tierRates
            self.penaltyRates = penaltyRates
        }
    }
}
