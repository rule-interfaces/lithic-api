public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCard: Hashable, Sendable, JSON.Coded {
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var transactionCount: Int64

        public init(cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, transactionCount: Int64) {
            self.cardToken = cardToken
            self.accountToken = accountToken
            self.transactionCount = transactionCount
        }
    }
}
