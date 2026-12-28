public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagementOperationEvent: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var type: Lithic.ManagementOperationEvent.TypeValue
        public var result: Lithic.ManagementOperationEvent.Result
        public var detailedResults: [Lithic.ManagementOperationEvent.DetailedResults]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memo: String
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var subtype: String?

        public init(
            amount: Int64,
            type: Lithic.ManagementOperationEvent.TypeValue,
            result: Lithic.ManagementOperationEvent.Result,
            detailedResults: [Lithic.ManagementOperationEvent.DetailedResults],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memo: String,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            subtype: String? = nil
        ) {
            self.amount = amount
            self.type = type
            self.result = result
            self.detailedResults = detailedResults
            self.created = created
            self.token = token
            self.memo = memo
            self.effectiveDate = effectiveDate
            self.subtype = subtype
        }
    }
}

extension Lithic.ManagementOperationEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOSS_WRITE_OFF": .lossWriteOff
            case "CASH_BACK": .cashBack
            case "CASH_BACK_REVERSAL": .cashBackReversal
            case "CURRENCY_CONVERSION": .currencyConversion
            case "CURRENCY_CONVERSION_REVERSAL": .currencyConversionReversal
            case "INTEREST": .interest
            case "INTEREST_REVERSAL": .interestReversal
            case "EXTERNAL_INTEREST_EARNED": .externalInterestEarned
            case "EXTERNAL_INTEREST_EARNED_REVERSAL": .externalInterestEarnedReversal
            case "INSTALLMENT_FEE": .installmentFee
            case "INSTALLMENT_FEE_REVERSAL": .installmentFeeReversal
            case "LATE_PAYMENT": .latePayment
            case "LATE_PAYMENT_REVERSAL": .latePaymentReversal
            case "BILLING_ERROR": .billingError
            case "BILLING_ERROR_REVERSAL": .billingErrorReversal
            case "PROVISIONAL_CREDIT": .provisionalCredit
            case "PROVISIONAL_CREDIT_REVERSAL": .provisionalCreditReversal
            case "RETURNED_PAYMENT": .returnedPayment
            case "RETURNED_PAYMENT_REVERSAL": .returnedPaymentReversal
            case "DISPUTE_WON": .disputeWon
            case "DISPUTE_WON_REVERSAL": .disputeWonReversal
            case "DISBURSE": .disburse
            case "DISBURSE_REVERSAL": .disburseReversal
            case "ANNUAL": .annual
            case "ANNUAL_REVERSAL": .annualReversal
            case "QUARTERLY": .quarterly
            case "QUARTERLY_REVERSAL": .quarterlyReversal
            case "MONTHLY": .monthly
            case "MONTHLY_REVERSAL": .monthlyReversal
            case "FEE": .fee
            case "FEE_REVERSAL": .feeReversal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lossWriteOff: "LOSS_WRITE_OFF"
        case .cashBack: "CASH_BACK"
        case .cashBackReversal: "CASH_BACK_REVERSAL"
        case .currencyConversion: "CURRENCY_CONVERSION"
        case .currencyConversionReversal: "CURRENCY_CONVERSION_REVERSAL"
        case .interest: "INTEREST"
        case .interestReversal: "INTEREST_REVERSAL"
        case .externalInterestEarned: "EXTERNAL_INTEREST_EARNED"
        case .externalInterestEarnedReversal: "EXTERNAL_INTEREST_EARNED_REVERSAL"
        case .installmentFee: "INSTALLMENT_FEE"
        case .installmentFeeReversal: "INSTALLMENT_FEE_REVERSAL"
        case .latePayment: "LATE_PAYMENT"
        case .latePaymentReversal: "LATE_PAYMENT_REVERSAL"
        case .billingError: "BILLING_ERROR"
        case .billingErrorReversal: "BILLING_ERROR_REVERSAL"
        case .provisionalCredit: "PROVISIONAL_CREDIT"
        case .provisionalCreditReversal: "PROVISIONAL_CREDIT_REVERSAL"
        case .returnedPayment: "RETURNED_PAYMENT"
        case .returnedPaymentReversal: "RETURNED_PAYMENT_REVERSAL"
        case .disputeWon: "DISPUTE_WON"
        case .disputeWonReversal: "DISPUTE_WON_REVERSAL"
        case .disburse: "DISBURSE"
        case .disburseReversal: "DISBURSE_REVERSAL"
        case .annual: "ANNUAL"
        case .annualReversal: "ANNUAL_REVERSAL"
        case .quarterly: "QUARTERLY"
        case .quarterlyReversal: "QUARTERLY_REVERSAL"
        case .monthly: "MONTHLY"
        case .monthlyReversal: "MONTHLY_REVERSAL"
        case .fee: "FEE"
        case .feeReversal: "FEE_REVERSAL"
        case .other(let value): value
        }
    }
}

extension Lithic.ManagementOperationEvent.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Lithic.ManagementOperationEvent.DetailedResults {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "INSUFFICIENT_FUNDS": .insufficientFunds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .insufficientFunds: "INSUFFICIENT_FUNDS"
        case .other(let value): value
        }
    }
}

extension Lithic.ManagementOperationEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lossWriteOff
        case cashBack
        case cashBackReversal
        case currencyConversion
        case currencyConversionReversal
        case interest
        case interestReversal
        case externalInterestEarned
        case externalInterestEarnedReversal
        case installmentFee
        case installmentFeeReversal
        case latePayment
        case latePaymentReversal
        case billingError
        case billingErrorReversal
        case provisionalCredit
        case provisionalCreditReversal
        case returnedPayment
        case returnedPaymentReversal
        case disputeWon
        case disputeWonReversal
        case disburse
        case disburseReversal
        case annual
        case annualReversal
        case quarterly
        case quarterlyReversal
        case monthly
        case monthlyReversal
        case fee
        case feeReversal
        case other(String)
    }
}

extension Lithic.ManagementOperationEvent {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.ManagementOperationEvent {
    public enum DetailedResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case insufficientFunds
        case other(String)
    }
}
