public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedAccountTokens: Hashable, Sendable, JSON.Coded {
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.businessAccountToken = businessAccountToken
            self.accountToken = accountToken
        }
    }
}
