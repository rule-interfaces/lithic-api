public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementResponse: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var statementStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var statementEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var daysInBillingCycle: Int64
        public var creditLimit: Int64
        public var availableCredit: Int64
        public var startingBalance: Int64
        public var endingBalance: Int64
        public var periodTotals: Lithic.StatementTotals
        public var ytdTotals: Lithic.StatementTotals
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var accountStanding: Lithic.AccountStanding
        public var amountDue: Lithic.AmountDue
        public var statementType: Lithic.StatementResponse.StatementType
        public var currency: String
        public var nextStatementEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var paymentDueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var nextPaymentDueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var statementTotals: Lithic.StatementTotals?
        public var creditProductToken: String?
        public var payoffDetails: Lithic.PayoffDetails?
        public var interestDetails: Lithic.InterestDetails?

        @inline(never)
        public init(
            token: String,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            statementStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            statementEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            daysInBillingCycle: Int64,
            creditLimit: Int64,
            availableCredit: Int64,
            startingBalance: Int64,
            endingBalance: Int64,
            periodTotals: Lithic.StatementTotals,
            ytdTotals: Lithic.StatementTotals,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accountStanding: Lithic.AccountStanding,
            amountDue: Lithic.AmountDue,
            statementType: Lithic.StatementResponse.StatementType,
            currency: String,
            nextStatementEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            paymentDueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            nextPaymentDueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            statementTotals: Lithic.StatementTotals? = nil,
            creditProductToken: String? = nil,
            payoffDetails: Lithic.PayoffDetails? = nil,
            interestDetails: Lithic.InterestDetails? = nil
        ) {
            self.token = token
            self.financialAccountToken = financialAccountToken
            self.statementStartDate = statementStartDate
            self.statementEndDate = statementEndDate
            self.daysInBillingCycle = daysInBillingCycle
            self.creditLimit = creditLimit
            self.availableCredit = availableCredit
            self.startingBalance = startingBalance
            self.endingBalance = endingBalance
            self.periodTotals = periodTotals
            self.ytdTotals = ytdTotals
            self.created = created
            self.updated = updated
            self.accountStanding = accountStanding
            self.amountDue = amountDue
            self.statementType = statementType
            self.currency = currency
            self.nextStatementEndDate = nextStatementEndDate
            self.paymentDueDate = paymentDueDate
            self.nextPaymentDueDate = nextPaymentDueDate
            self.statementTotals = statementTotals
            self.creditProductToken = creditProductToken
            self.payoffDetails = payoffDetails
            self.interestDetails = interestDetails
        }
    }
}

extension Lithic.StatementResponse.StatementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INITIAL": .initial
            case "PERIOD_END": .periodEnd
            case "FINAL": .final
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initial: "INITIAL"
        case .periodEnd: "PERIOD_END"
        case .final: "FINAL"
        case .other(let value): value
        }
    }
}

extension Lithic.StatementResponse {
    public enum StatementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initial
        case periodEnd
        case final
        case other(String)
    }
}
