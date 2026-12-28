public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantLockParameters: Hashable, Sendable, JSON.Coded {
        public var merchants: [Lithic.MerchantLockParameters.Merchants]
        public var lockedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(merchants: [Lithic.MerchantLockParameters.Merchants], lockedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.merchants = merchants
            self.lockedAt = lockedAt
        }
    }
}

extension Lithic.MerchantLockParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchants: Hashable, Sendable, JSON.Coded {
        public var merchantId: String?
        public var descriptor: String?
        public var comment: String?

        public init(merchantId: String? = nil, descriptor: String? = nil, comment: String? = nil) {
            self.merchantId = merchantId
            self.descriptor = descriptor
            self.comment = comment
        }
    }
}
