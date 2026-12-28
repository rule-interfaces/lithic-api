public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalsResponse: Hashable, Sendable, JSON.Coded {
        public var avgTransactionAmount: Double?
        public var stdevTransactionAmount: Double?
        public var approvedTxnCount: Int64?
        @Named("avg_transaction_amount_7d")
        public var avgTransactionAmount7D: Double?
        @Named("stdev_transaction_amount_7d")
        public var stdevTransactionAmount7D: Double?
        @Named("approved_txn_count_7d")
        public var approvedTxnCount7D: Int64?
        @Named("avg_transaction_amount_30d")
        public var avgTransactionAmount30D: Double?
        @Named("stdev_transaction_amount_30d")
        public var stdevTransactionAmount30D: Double?
        @Named("approved_txn_count_30d")
        public var approvedTxnCount30D: Int64?
        @Named("avg_transaction_amount_90d")
        public var avgTransactionAmount90D: Double?
        @Named("stdev_transaction_amount_90d")
        public var stdevTransactionAmount90D: Double?
        @Named("approved_txn_count_90d")
        public var approvedTxnCount90D: Int64?
        public var isFirstTransaction: Bool?
        public var timeSinceLastTransactionDays: Double?
        public var threeDsSuccessRate: Double?
        public var distinctCountryCount: Int64?
        public var distinctMccCount: Int64?
        public var seenCountries: [String]?
        public var seenMccs: [String]?
        public var seenMerchants: [String]?
        public var firstTxnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastTxnApprovedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastCpCountry: String?
        public var lastCpPostalCode: String?
        public var lastCpTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var approvedTxnAmountM2: Double?
        @Named("approved_txn_amount_m2_7d")
        public var approvedTxnAmountM27D: Double?
        @Named("approved_txn_amount_m2_30d")
        public var approvedTxnAmountM230D: Double?
        @Named("approved_txn_amount_m2_90d")
        public var approvedTxnAmountM290D: Double?
        public var threeDsSuccessCount: Int64?
        public var threeDsTotalCount: Int64?

        public init(
            avgTransactionAmount: Double? = nil,
            stdevTransactionAmount: Double? = nil,
            approvedTxnCount: Int64? = nil,
            avgTransactionAmount7D: Double? = nil,
            stdevTransactionAmount7D: Double? = nil,
            approvedTxnCount7D: Int64? = nil,
            avgTransactionAmount30D: Double? = nil,
            stdevTransactionAmount30D: Double? = nil,
            approvedTxnCount30D: Int64? = nil,
            avgTransactionAmount90D: Double? = nil,
            stdevTransactionAmount90D: Double? = nil,
            approvedTxnCount90D: Int64? = nil,
            isFirstTransaction: Bool? = nil,
            timeSinceLastTransactionDays: Double? = nil,
            threeDsSuccessRate: Double? = nil,
            distinctCountryCount: Int64? = nil,
            distinctMccCount: Int64? = nil,
            seenCountries: [String]? = nil,
            seenMccs: [String]? = nil,
            seenMerchants: [String]? = nil,
            firstTxnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastTxnApprovedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastCpCountry: String? = nil,
            lastCpPostalCode: String? = nil,
            lastCpTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            approvedTxnAmountM2: Double? = nil,
            approvedTxnAmountM27D: Double? = nil,
            approvedTxnAmountM230D: Double? = nil,
            approvedTxnAmountM290D: Double? = nil,
            threeDsSuccessCount: Int64? = nil,
            threeDsTotalCount: Int64? = nil
        ) {
            self.avgTransactionAmount = avgTransactionAmount
            self.stdevTransactionAmount = stdevTransactionAmount
            self.approvedTxnCount = approvedTxnCount
            self.avgTransactionAmount7D = avgTransactionAmount7D
            self.stdevTransactionAmount7D = stdevTransactionAmount7D
            self.approvedTxnCount7D = approvedTxnCount7D
            self.avgTransactionAmount30D = avgTransactionAmount30D
            self.stdevTransactionAmount30D = stdevTransactionAmount30D
            self.approvedTxnCount30D = approvedTxnCount30D
            self.avgTransactionAmount90D = avgTransactionAmount90D
            self.stdevTransactionAmount90D = stdevTransactionAmount90D
            self.approvedTxnCount90D = approvedTxnCount90D
            self.isFirstTransaction = isFirstTransaction
            self.timeSinceLastTransactionDays = timeSinceLastTransactionDays
            self.threeDsSuccessRate = threeDsSuccessRate
            self.distinctCountryCount = distinctCountryCount
            self.distinctMccCount = distinctMccCount
            self.seenCountries = seenCountries
            self.seenMccs = seenMccs
            self.seenMerchants = seenMerchants
            self.firstTxnAt = firstTxnAt
            self.lastTxnApprovedAt = lastTxnApprovedAt
            self.lastCpCountry = lastCpCountry
            self.lastCpPostalCode = lastCpPostalCode
            self.lastCpTimestamp = lastCpTimestamp
            self.approvedTxnAmountM2 = approvedTxnAmountM2
            self.approvedTxnAmountM27D = approvedTxnAmountM27D
            self.approvedTxnAmountM230D = approvedTxnAmountM230D
            self.approvedTxnAmountM290D = approvedTxnAmountM290D
            self.threeDsSuccessCount = threeDsSuccessCount
            self.threeDsTotalCount = threeDsTotalCount
        }
    }
}
