public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettlementReport: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currency: String
        public var details: [Lithic.SettlementSummaryDetails]
        public var disputesGrossAmount: Int64
        public var interchangeGrossAmount: Int64
        public var isComplete: Bool
        public var otherFeesGrossAmount: Int64
        public var reportDate: String
        public var settledNetAmount: Int64
        public var transactionsGrossAmount: Int64
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            currency: String,
            details: [Lithic.SettlementSummaryDetails],
            disputesGrossAmount: Int64,
            interchangeGrossAmount: Int64,
            isComplete: Bool,
            otherFeesGrossAmount: Int64,
            reportDate: String,
            settledNetAmount: Int64,
            transactionsGrossAmount: Int64,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.created = created
            self.currency = currency
            self.details = details
            self.disputesGrossAmount = disputesGrossAmount
            self.interchangeGrossAmount = interchangeGrossAmount
            self.isComplete = isComplete
            self.otherFeesGrossAmount = otherFeesGrossAmount
            self.reportDate = reportDate
            self.settledNetAmount = settledNetAmount
            self.transactionsGrossAmount = transactionsGrossAmount
            self.updated = updated
        }
    }
}
