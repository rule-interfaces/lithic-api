public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingEventSettlement: Hashable, Sendable, JSON.Coded {
        public var settledGrossAmount: Int64
        public var networkSettlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(settledGrossAmount: Int64, networkSettlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.settledGrossAmount = settledGrossAmount
            self.networkSettlementDate = networkSettlementDate
        }
    }
}
