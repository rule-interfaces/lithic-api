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
    public struct LoanTapeResponse: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: Int64
        public var ytdTotals: Lithic.StatementTotals
        public var periodTotals: Lithic.StatementTotals
        public var dayTotals: Lithic.StatementTotals
        public var balances: Lithic.Balances
        public var startingBalance: Int64
        public var endingBalance: Int64
        public var creditLimit: Int64
        public var availableCredit: Int64
        public var excessCredits: Int64
        public var accountStanding: Lithic.AccountStanding
        public var creditProductToken: String
        public var paymentAllocation: Lithic.PaymentAllocation
        public var minimumPaymentBalance: Lithic.BalanceDetails
        public var previousStatementBalance: Lithic.BalanceDetails
        public var currency: String
        public var dayOfPeriod: Int64?
        public var tier: String?
        public var paymentOnlyAllocation: Lithic.PaymentAllocation?
        public var interestDetails: Lithic.InterestDetails?

        @inline(never)
        public init(
            token: String,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: Int64,
            ytdTotals: Lithic.StatementTotals,
            periodTotals: Lithic.StatementTotals,
            dayTotals: Lithic.StatementTotals,
            balances: Lithic.Balances,
            startingBalance: Int64,
            endingBalance: Int64,
            creditLimit: Int64,
            availableCredit: Int64,
            excessCredits: Int64,
            accountStanding: Lithic.AccountStanding,
            creditProductToken: String,
            paymentAllocation: Lithic.PaymentAllocation,
            minimumPaymentBalance: Lithic.BalanceDetails,
            previousStatementBalance: Lithic.BalanceDetails,
            currency: String,
            dayOfPeriod: Int64? = nil,
            tier: String? = nil,
            paymentOnlyAllocation: Lithic.PaymentAllocation? = nil,
            interestDetails: Lithic.InterestDetails? = nil
        ) {
            self.token = token
            self.financialAccountToken = financialAccountToken
            self.date = date
            self.created = created
            self.updated = updated
            self.version = version
            self.ytdTotals = ytdTotals
            self.periodTotals = periodTotals
            self.dayTotals = dayTotals
            self.balances = balances
            self.startingBalance = startingBalance
            self.endingBalance = endingBalance
            self.creditLimit = creditLimit
            self.availableCredit = availableCredit
            self.excessCredits = excessCredits
            self.accountStanding = accountStanding
            self.creditProductToken = creditProductToken
            self.paymentAllocation = paymentAllocation
            self.minimumPaymentBalance = minimumPaymentBalance
            self.previousStatementBalance = previousStatementBalance
            self.currency = currency
            self.dayOfPeriod = dayOfPeriod
            self.tier = tier
            self.paymentOnlyAllocation = paymentOnlyAllocation
            self.interestDetails = interestDetails
        }
    }
}
