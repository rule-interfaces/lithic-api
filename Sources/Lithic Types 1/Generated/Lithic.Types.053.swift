public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestRate: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var rate: String

        public init(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, rate: String) {
            self.effectiveDate = effectiveDate
            self.rate = rate
        }
    }
}
