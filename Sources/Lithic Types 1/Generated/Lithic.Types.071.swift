public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCaseTransaction: Hashable, Sendable, JSON.Coded {
        public let category: Lithic.PaymentCaseTransaction.Category
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var transactionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            transactionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.token = token
            self.financialAccountToken = financialAccountToken
            self.transactionCreatedAt = transactionCreatedAt
            self.addedAt = addedAt
            self.accountToken = accountToken
            self.category = .payment
        }

        private init(
            category: Lithic.PaymentCaseTransaction.Category,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            transactionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.category = category
            self.token = token
            self.financialAccountToken = financialAccountToken
            self.transactionCreatedAt = transactionCreatedAt
            self.addedAt = addedAt
            self.accountToken = accountToken
        }
    }
}

extension Lithic.PaymentCaseTransaction.Category {
    public var description: String { rawValue }
}

extension Lithic.PaymentCaseTransaction {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payment = "PAYMENT"
    }
}
