public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
        public var availableAmount: Int64
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currency: String
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var financialAccountType: Lithic.Balance.FinancialAccountType
        public var pendingAmount: Int64
        public var totalAmount: Int64
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            availableAmount: Int64,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            currency: String,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialAccountType: Lithic.Balance.FinancialAccountType,
            pendingAmount: Int64,
            totalAmount: Int64,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.availableAmount = availableAmount
            self.created = created
            self.currency = currency
            self.financialAccountToken = financialAccountToken
            self.financialAccountType = financialAccountType
            self.pendingAmount = pendingAmount
            self.totalAmount = totalAmount
            self.updated = updated
            self.lastTransactionEventToken = lastTransactionEventToken
            self.lastTransactionToken = lastTransactionToken
        }
    }
}

extension Lithic.Balance.FinancialAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ISSUING": .issuing
            case "OPERATING": .operating
            case "PROGRAM_RECEIVABLES": .programReceivables
            case "RESERVE": .reserve
            case "SECURITY": .security
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .issuing: "ISSUING"
        case .operating: "OPERATING"
        case .programReceivables: "PROGRAM_RECEIVABLES"
        case .reserve: "RESERVE"
        case .security: "SECURITY"
        case .other(let value): value
        }
    }
}

extension Lithic.Balance {
    public enum FinancialAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case issuing
        case operating
        case programReceivables
        case reserve
        case security
        case other(String)
    }
}
