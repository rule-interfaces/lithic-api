public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardProgram: Hashable, Sendable, JSON.Coded {
        public var accountLevelManagementEnabled: Bool
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var panRangeEnd: String
        public var panRangeStart: String
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cardholderCurrency: String?
        public var settlementCurrencies: [String]?

        public init(
            accountLevelManagementEnabled: Bool,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            panRangeEnd: String,
            panRangeStart: String,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cardholderCurrency: String? = nil,
            settlementCurrencies: [String]? = nil
        ) {
            self.accountLevelManagementEnabled = accountLevelManagementEnabled
            self.created = created
            self.name = name
            self.panRangeEnd = panRangeEnd
            self.panRangeStart = panRangeStart
            self.token = token
            self.cardholderCurrency = cardholderCurrency
            self.settlementCurrencies = settlementCurrencies
        }
    }
}
