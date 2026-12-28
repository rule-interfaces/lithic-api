public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardCaseTransaction: Hashable, Sendable, JSON.Coded {
        public let category: Lithic.CardCaseTransaction.Category
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var transactionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            transactionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.token = token
            self.cardToken = cardToken
            self.accountToken = accountToken
            self.transactionCreatedAt = transactionCreatedAt
            self.addedAt = addedAt
            self.category = .card
        }

        private init(
            category: Lithic.CardCaseTransaction.Category,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            transactionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.category = category
            self.token = token
            self.cardToken = cardToken
            self.accountToken = accountToken
            self.transactionCreatedAt = transactionCreatedAt
            self.addedAt = addedAt
        }
    }
}

extension Lithic.CardCaseTransaction.Category {
    public var description: String { rawValue }
}

extension Lithic.CardCaseTransaction {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case card = "CARD"
    }
}
