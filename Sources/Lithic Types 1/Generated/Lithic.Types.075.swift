public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionSeries: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var relatedTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var relatedTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(type: String, relatedTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, relatedTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.type = type
            self.relatedTransactionToken = relatedTransactionToken
            self.relatedTransactionEventToken = relatedTransactionEventToken
        }
    }
}
