public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementLineItemResponse: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var financialTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var financialTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var category: Lithic.StatementLineItemResponse.Category
        public var eventType: Lithic.StatementLineItemResponse.EventType
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var amount: Int64
        public var currency: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var eventSubtype: String?
        public var loanTapeDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var descriptor: String?

        public init(
            token: String,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            category: Lithic.StatementLineItemResponse.Category,
            eventType: Lithic.StatementLineItemResponse.EventType,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            amount: Int64,
            currency: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            eventSubtype: String? = nil,
            loanTapeDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            descriptor: String? = nil
        ) {
            self.token = token
            self.financialAccountToken = financialAccountToken
            self.financialTransactionToken = financialTransactionToken
            self.financialTransactionEventToken = financialTransactionEventToken
            self.category = category
            self.eventType = eventType
            self.effectiveDate = effectiveDate
            self.amount = amount
            self.currency = currency
            self.created = created
            self.cardToken = cardToken
            self.eventSubtype = eventSubtype
            self.loanTapeDate = loanTapeDate
            self.descriptor = descriptor
        }
    }
}

extension Lithic.StatementLineItemResponse.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH": .ach
            case "WIRE": .wire
            case "STABLECOIN": .stablecoin
            case "INTRA_BANK": .intraBank
            case "BALANCE_OR_FUNDING": .balanceOrFunding
            case "FEE": .fee
            case "REWARD": .reward
            case "ADJUSTMENT": .adjustment
            case "DERECOGNITION": .derecognition
            case "DISPUTE": .dispute
            case "CARD": .card
            case "EXTERNAL_ACH": .externalAch
            case "EXTERNAL_CHECK": .externalCheck
            case "EXTERNAL_FEDNOW": .externalFednow
            case "EXTERNAL_RTP": .externalRtp
            case "EXTERNAL_STABLECOIN": .externalStablecoin
            case "EXTERNAL_TRANSFER": .externalTransfer
            case "EXTERNAL_WIRE": .externalWire
            case "MANAGEMENT_ADJUSTMENT": .managementAdjustment
            case "MANAGEMENT_DISPUTE": .managementDispute
            case "MANAGEMENT_FEE": .managementFee
            case "MANAGEMENT_REWARD": .managementReward
            case "MANAGEMENT_DISBURSEMENT": .managementDisbursement
            case "HOLD": .hold
            case "PROGRAM_FUNDING": .programFunding
            case "PROGRAM_TRANSFER": .programTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ACH"
        case .wire: "WIRE"
        case .stablecoin: "STABLECOIN"
        case .intraBank: "INTRA_BANK"
        case .balanceOrFunding: "BALANCE_OR_FUNDING"
        case .fee: "FEE"
        case .reward: "REWARD"
        case .adjustment: "ADJUSTMENT"
        case .derecognition: "DERECOGNITION"
        case .dispute: "DISPUTE"
        case .card: "CARD"
        case .externalAch: "EXTERNAL_ACH"
        case .externalCheck: "EXTERNAL_CHECK"
        case .externalFednow: "EXTERNAL_FEDNOW"
        case .externalRtp: "EXTERNAL_RTP"
        case .externalStablecoin: "EXTERNAL_STABLECOIN"
        case .externalTransfer: "EXTERNAL_TRANSFER"
        case .externalWire: "EXTERNAL_WIRE"
        case .managementAdjustment: "MANAGEMENT_ADJUSTMENT"
        case .managementDispute: "MANAGEMENT_DISPUTE"
        case .managementFee: "MANAGEMENT_FEE"
        case .managementReward: "MANAGEMENT_REWARD"
        case .managementDisbursement: "MANAGEMENT_DISBURSEMENT"
        case .hold: "HOLD"
        case .programFunding: "PROGRAM_FUNDING"
        case .programTransfer: "PROGRAM_TRANSFER"
        case .other(let value): value
        }
    }
}

extension Lithic.StatementLineItemResponse.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH_ORIGINATION_CANCELLED": .achOriginationCancelled
            case "ACH_ORIGINATION_INITIATED": .achOriginationInitiated
            case "ACH_ORIGINATION_PROCESSED": .achOriginationProcessed
            case "ACH_ORIGINATION_RELEASED": .achOriginationReleased
            case "ACH_ORIGINATION_REJECTED": .achOriginationRejected
            case "ACH_ORIGINATION_REVIEWED": .achOriginationReviewed
            case "ACH_ORIGINATION_SETTLED": .achOriginationSettled
            case "ACH_ORIGINATION_SUBMITTED": .achOriginationSubmitted
            case "ACH_RECEIPT_PROCESSED": .achReceiptProcessed
            case "ACH_RECEIPT_RELEASED": .achReceiptReleased
            case "ACH_RECEIPT_SETTLED": .achReceiptSettled
            case "ACH_RETURN_INITIATED": .achReturnInitiated
            case "ACH_RETURN_PROCESSED": .achReturnProcessed
            case "ACH_RETURN_REJECTED": .achReturnRejected
            case "ACH_RETURN_SETTLED": .achReturnSettled
            case "AUTHORIZATION": .authorization
            case "AUTHORIZATION_ADVICE": .authorizationAdvice
            case "AUTHORIZATION_EXPIRY": .authorizationExpiry
            case "AUTHORIZATION_REVERSAL": .authorizationReversal
            case "BALANCE_INQUIRY": .balanceInquiry
            case "BILLING_ERROR": .billingError
            case "BILLING_ERROR_REVERSAL": .billingErrorReversal
            case "CARD_TO_CARD": .cardToCard
            case "CASH_BACK": .cashBack
            case "CASH_BACK_REVERSAL": .cashBackReversal
            case "CLEARING": .clearing
            case "COLLECTION": .collection
            case "CORRECTION_CREDIT": .correctionCredit
            case "CORRECTION_DEBIT": .correctionDebit
            case "CREDIT_AUTHORIZATION": .creditAuthorization
            case "CREDIT_AUTHORIZATION_ADVICE": .creditAuthorizationAdvice
            case "CURRENCY_CONVERSION": .currencyConversion
            case "CURRENCY_CONVERSION_REVERSAL": .currencyConversionReversal
            case "DISPUTE_WON": .disputeWon
            case "EXTERNAL_ACH_CANCELED": .externalAchCanceled
            case "EXTERNAL_ACH_INITIATED": .externalAchInitiated
            case "EXTERNAL_ACH_RELEASED": .externalAchReleased
            case "EXTERNAL_ACH_REVERSED": .externalAchReversed
            case "EXTERNAL_ACH_SETTLED": .externalAchSettled
            case "EXTERNAL_CHECK_CANCELED": .externalCheckCanceled
            case "EXTERNAL_CHECK_INITIATED": .externalCheckInitiated
            case "EXTERNAL_CHECK_RELEASED": .externalCheckReleased
            case "EXTERNAL_CHECK_REVERSED": .externalCheckReversed
            case "EXTERNAL_CHECK_SETTLED": .externalCheckSettled
            case "EXTERNAL_FEDNOW_CANCELED": .externalFednowCanceled
            case "EXTERNAL_FEDNOW_INITIATED": .externalFednowInitiated
            case "EXTERNAL_FEDNOW_RELEASED": .externalFednowReleased
            case "EXTERNAL_FEDNOW_REVERSED": .externalFednowReversed
            case "EXTERNAL_FEDNOW_SETTLED": .externalFednowSettled
            case "EXTERNAL_INTEREST_EARNED": .externalInterestEarned
            case "EXTERNAL_INTEREST_EARNED_REVERSAL": .externalInterestEarnedReversal
            case "EXTERNAL_RTP_CANCELED": .externalRtpCanceled
            case "EXTERNAL_RTP_INITIATED": .externalRtpInitiated
            case "EXTERNAL_RTP_RELEASED": .externalRtpReleased
            case "EXTERNAL_RTP_REVERSED": .externalRtpReversed
            case "EXTERNAL_RTP_SETTLED": .externalRtpSettled
            case "EXTERNAL_STABLECOIN_CANCELED": .externalStablecoinCanceled
            case "EXTERNAL_STABLECOIN_INITIATED": .externalStablecoinInitiated
            case "EXTERNAL_STABLECOIN_RELEASED": .externalStablecoinReleased
            case "EXTERNAL_STABLECOIN_REVERSED": .externalStablecoinReversed
            case "EXTERNAL_STABLECOIN_SETTLED": .externalStablecoinSettled
            case "EXTERNAL_TRANSFER_CANCELED": .externalTransferCanceled
            case "EXTERNAL_TRANSFER_INITIATED": .externalTransferInitiated
            case "EXTERNAL_TRANSFER_RELEASED": .externalTransferReleased
            case "EXTERNAL_TRANSFER_REVERSED": .externalTransferReversed
            case "EXTERNAL_TRANSFER_SETTLED": .externalTransferSettled
            case "EXTERNAL_WIRE_CANCELED": .externalWireCanceled
            case "EXTERNAL_WIRE_INITIATED": .externalWireInitiated
            case "EXTERNAL_WIRE_RELEASED": .externalWireReleased
            case "EXTERNAL_WIRE_REVERSED": .externalWireReversed
            case "EXTERNAL_WIRE_SETTLED": .externalWireSettled
            case "FEE": .fee
            case "FEE_REVERSAL": .feeReversal
            case "FINANCIAL_AUTHORIZATION": .financialAuthorization
            case "FINANCIAL_CREDIT_AUTHORIZATION": .financialCreditAuthorization
            case "INSTALLMENT_FEE": .installmentFee
            case "INSTALLMENT_FEE_REVERSAL": .installmentFeeReversal
            case "INTEREST": .interest
            case "INTEREST_REVERSAL": .interestReversal
            case "INTERNAL_ADJUSTMENT": .internalAdjustment
            case "INTRA_BANK_CANCELED": .intraBankCanceled
            case "INTRA_BANK_INITIATED": .intraBankInitiated
            case "INTRA_BANK_SETTLED": .intraBankSettled
            case "LATE_PAYMENT": .latePayment
            case "LATE_PAYMENT_REVERSAL": .latePaymentReversal
            case "LOSS_WRITE_OFF": .lossWriteOff
            case "PROVISIONAL_CREDIT": .provisionalCredit
            case "PROVISIONAL_CREDIT_REVERSAL": .provisionalCreditReversal
            case "SERVICE": .service
            case "RETURN": .`return`
            case "RETURN_REVERSAL": .returnReversal
            case "TRANSFER": .transfer
            case "TRANSFER_INSUFFICIENT_FUNDS": .transferInsufficientFunds
            case "RETURNED_PAYMENT": .returnedPayment
            case "RETURNED_PAYMENT_REVERSAL": .returnedPaymentReversal
            case "LITHIC_NETWORK_PAYMENT": .lithicNetworkPayment
            case "LITHIC_PROGRAM_TRANSFER": .lithicProgramTransfer
            case "BANK_PROGRAM_TRANSFER": .bankProgramTransfer
            case "ANNUAL": .annual
            case "ANNUAL_REVERSAL": .annualReversal
            case "QUARTERLY": .quarterly
            case "QUARTERLY_REVERSAL": .quarterlyReversal
            case "MONTHLY": .monthly
            case "MONTHLY_REVERSAL": .monthlyReversal
            case "ACCOUNT_TO_ACCOUNT": .accountToAccount
            case "STABLECOIN_RECEIVED": .stablecoinReceived
            case "STABLECOIN_INITIATED": .stablecoinInitiated
            case "STABLECOIN_REVIEWED": .stablecoinReviewed
            case "STABLECOIN_SENT": .stablecoinSent
            case "STABLECOIN_SETTLED": .stablecoinSettled
            case "STABLECOIN_REJECTED": .stablecoinRejected
            case "INSTANCE_TO_INSTANCE": .instanceToInstance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achOriginationCancelled: "ACH_ORIGINATION_CANCELLED"
        case .achOriginationInitiated: "ACH_ORIGINATION_INITIATED"
        case .achOriginationProcessed: "ACH_ORIGINATION_PROCESSED"
        case .achOriginationReleased: "ACH_ORIGINATION_RELEASED"
        case .achOriginationRejected: "ACH_ORIGINATION_REJECTED"
        case .achOriginationReviewed: "ACH_ORIGINATION_REVIEWED"
        case .achOriginationSettled: "ACH_ORIGINATION_SETTLED"
        case .achOriginationSubmitted: "ACH_ORIGINATION_SUBMITTED"
        case .achReceiptProcessed: "ACH_RECEIPT_PROCESSED"
        case .achReceiptReleased: "ACH_RECEIPT_RELEASED"
        case .achReceiptSettled: "ACH_RECEIPT_SETTLED"
        case .achReturnInitiated: "ACH_RETURN_INITIATED"
        case .achReturnProcessed: "ACH_RETURN_PROCESSED"
        case .achReturnRejected: "ACH_RETURN_REJECTED"
        case .achReturnSettled: "ACH_RETURN_SETTLED"
        case .authorization: "AUTHORIZATION"
        case .authorizationAdvice: "AUTHORIZATION_ADVICE"
        case .authorizationExpiry: "AUTHORIZATION_EXPIRY"
        case .authorizationReversal: "AUTHORIZATION_REVERSAL"
        case .balanceInquiry: "BALANCE_INQUIRY"
        case .billingError: "BILLING_ERROR"
        case .billingErrorReversal: "BILLING_ERROR_REVERSAL"
        case .cardToCard: "CARD_TO_CARD"
        case .cashBack: "CASH_BACK"
        case .cashBackReversal: "CASH_BACK_REVERSAL"
        case .clearing: "CLEARING"
        case .collection: "COLLECTION"
        case .correctionCredit: "CORRECTION_CREDIT"
        case .correctionDebit: "CORRECTION_DEBIT"
        case .creditAuthorization: "CREDIT_AUTHORIZATION"
        case .creditAuthorizationAdvice: "CREDIT_AUTHORIZATION_ADVICE"
        case .currencyConversion: "CURRENCY_CONVERSION"
        case .currencyConversionReversal: "CURRENCY_CONVERSION_REVERSAL"
        case .disputeWon: "DISPUTE_WON"
        case .externalAchCanceled: "EXTERNAL_ACH_CANCELED"
        case .externalAchInitiated: "EXTERNAL_ACH_INITIATED"
        case .externalAchReleased: "EXTERNAL_ACH_RELEASED"
        case .externalAchReversed: "EXTERNAL_ACH_REVERSED"
        case .externalAchSettled: "EXTERNAL_ACH_SETTLED"
        case .externalCheckCanceled: "EXTERNAL_CHECK_CANCELED"
        case .externalCheckInitiated: "EXTERNAL_CHECK_INITIATED"
        case .externalCheckReleased: "EXTERNAL_CHECK_RELEASED"
        case .externalCheckReversed: "EXTERNAL_CHECK_REVERSED"
        case .externalCheckSettled: "EXTERNAL_CHECK_SETTLED"
        case .externalFednowCanceled: "EXTERNAL_FEDNOW_CANCELED"
        case .externalFednowInitiated: "EXTERNAL_FEDNOW_INITIATED"
        case .externalFednowReleased: "EXTERNAL_FEDNOW_RELEASED"
        case .externalFednowReversed: "EXTERNAL_FEDNOW_REVERSED"
        case .externalFednowSettled: "EXTERNAL_FEDNOW_SETTLED"
        case .externalInterestEarned: "EXTERNAL_INTEREST_EARNED"
        case .externalInterestEarnedReversal: "EXTERNAL_INTEREST_EARNED_REVERSAL"
        case .externalRtpCanceled: "EXTERNAL_RTP_CANCELED"
        case .externalRtpInitiated: "EXTERNAL_RTP_INITIATED"
        case .externalRtpReleased: "EXTERNAL_RTP_RELEASED"
        case .externalRtpReversed: "EXTERNAL_RTP_REVERSED"
        case .externalRtpSettled: "EXTERNAL_RTP_SETTLED"
        case .externalStablecoinCanceled: "EXTERNAL_STABLECOIN_CANCELED"
        case .externalStablecoinInitiated: "EXTERNAL_STABLECOIN_INITIATED"
        case .externalStablecoinReleased: "EXTERNAL_STABLECOIN_RELEASED"
        case .externalStablecoinReversed: "EXTERNAL_STABLECOIN_REVERSED"
        case .externalStablecoinSettled: "EXTERNAL_STABLECOIN_SETTLED"
        case .externalTransferCanceled: "EXTERNAL_TRANSFER_CANCELED"
        case .externalTransferInitiated: "EXTERNAL_TRANSFER_INITIATED"
        case .externalTransferReleased: "EXTERNAL_TRANSFER_RELEASED"
        case .externalTransferReversed: "EXTERNAL_TRANSFER_REVERSED"
        case .externalTransferSettled: "EXTERNAL_TRANSFER_SETTLED"
        case .externalWireCanceled: "EXTERNAL_WIRE_CANCELED"
        case .externalWireInitiated: "EXTERNAL_WIRE_INITIATED"
        case .externalWireReleased: "EXTERNAL_WIRE_RELEASED"
        case .externalWireReversed: "EXTERNAL_WIRE_REVERSED"
        case .externalWireSettled: "EXTERNAL_WIRE_SETTLED"
        case .fee: "FEE"
        case .feeReversal: "FEE_REVERSAL"
        case .financialAuthorization: "FINANCIAL_AUTHORIZATION"
        case .financialCreditAuthorization: "FINANCIAL_CREDIT_AUTHORIZATION"
        case .installmentFee: "INSTALLMENT_FEE"
        case .installmentFeeReversal: "INSTALLMENT_FEE_REVERSAL"
        case .interest: "INTEREST"
        case .interestReversal: "INTEREST_REVERSAL"
        case .internalAdjustment: "INTERNAL_ADJUSTMENT"
        case .intraBankCanceled: "INTRA_BANK_CANCELED"
        case .intraBankInitiated: "INTRA_BANK_INITIATED"
        case .intraBankSettled: "INTRA_BANK_SETTLED"
        case .latePayment: "LATE_PAYMENT"
        case .latePaymentReversal: "LATE_PAYMENT_REVERSAL"
        case .lossWriteOff: "LOSS_WRITE_OFF"
        case .provisionalCredit: "PROVISIONAL_CREDIT"
        case .provisionalCreditReversal: "PROVISIONAL_CREDIT_REVERSAL"
        case .service: "SERVICE"
        case .`return`: "RETURN"
        case .returnReversal: "RETURN_REVERSAL"
        case .transfer: "TRANSFER"
        case .transferInsufficientFunds: "TRANSFER_INSUFFICIENT_FUNDS"
        case .returnedPayment: "RETURNED_PAYMENT"
        case .returnedPaymentReversal: "RETURNED_PAYMENT_REVERSAL"
        case .lithicNetworkPayment: "LITHIC_NETWORK_PAYMENT"
        case .lithicProgramTransfer: "LITHIC_PROGRAM_TRANSFER"
        case .bankProgramTransfer: "BANK_PROGRAM_TRANSFER"
        case .annual: "ANNUAL"
        case .annualReversal: "ANNUAL_REVERSAL"
        case .quarterly: "QUARTERLY"
        case .quarterlyReversal: "QUARTERLY_REVERSAL"
        case .monthly: "MONTHLY"
        case .monthlyReversal: "MONTHLY_REVERSAL"
        case .accountToAccount: "ACCOUNT_TO_ACCOUNT"
        case .stablecoinReceived: "STABLECOIN_RECEIVED"
        case .stablecoinInitiated: "STABLECOIN_INITIATED"
        case .stablecoinReviewed: "STABLECOIN_REVIEWED"
        case .stablecoinSent: "STABLECOIN_SENT"
        case .stablecoinSettled: "STABLECOIN_SETTLED"
        case .stablecoinRejected: "STABLECOIN_REJECTED"
        case .instanceToInstance: "INSTANCE_TO_INSTANCE"
        case .other(let value): value
        }
    }
}

extension Lithic.StatementLineItemResponse {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case wire
        case stablecoin
        case intraBank
        case balanceOrFunding
        case fee
        case reward
        case adjustment
        case derecognition
        case dispute
        case card
        case externalAch
        case externalCheck
        case externalFednow
        case externalRtp
        case externalStablecoin
        case externalTransfer
        case externalWire
        case managementAdjustment
        case managementDispute
        case managementFee
        case managementReward
        case managementDisbursement
        case hold
        case programFunding
        case programTransfer
        case other(String)
    }
}

extension Lithic.StatementLineItemResponse {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achOriginationCancelled
        case achOriginationInitiated
        case achOriginationProcessed
        case achOriginationReleased
        case achOriginationRejected
        case achOriginationReviewed
        case achOriginationSettled
        case achOriginationSubmitted
        case achReceiptProcessed
        case achReceiptReleased
        case achReceiptSettled
        case achReturnInitiated
        case achReturnProcessed
        case achReturnRejected
        case achReturnSettled
        case authorization
        case authorizationAdvice
        case authorizationExpiry
        case authorizationReversal
        case balanceInquiry
        case billingError
        case billingErrorReversal
        case cardToCard
        case cashBack
        case cashBackReversal
        case clearing
        case collection
        case correctionCredit
        case correctionDebit
        case creditAuthorization
        case creditAuthorizationAdvice
        case currencyConversion
        case currencyConversionReversal
        case disputeWon
        case externalAchCanceled
        case externalAchInitiated
        case externalAchReleased
        case externalAchReversed
        case externalAchSettled
        case externalCheckCanceled
        case externalCheckInitiated
        case externalCheckReleased
        case externalCheckReversed
        case externalCheckSettled
        case externalFednowCanceled
        case externalFednowInitiated
        case externalFednowReleased
        case externalFednowReversed
        case externalFednowSettled
        case externalInterestEarned
        case externalInterestEarnedReversal
        case externalRtpCanceled
        case externalRtpInitiated
        case externalRtpReleased
        case externalRtpReversed
        case externalRtpSettled
        case externalStablecoinCanceled
        case externalStablecoinInitiated
        case externalStablecoinReleased
        case externalStablecoinReversed
        case externalStablecoinSettled
        case externalTransferCanceled
        case externalTransferInitiated
        case externalTransferReleased
        case externalTransferReversed
        case externalTransferSettled
        case externalWireCanceled
        case externalWireInitiated
        case externalWireReleased
        case externalWireReversed
        case externalWireSettled
        case fee
        case feeReversal
        case financialAuthorization
        case financialCreditAuthorization
        case installmentFee
        case installmentFeeReversal
        case interest
        case interestReversal
        case internalAdjustment
        case intraBankCanceled
        case intraBankInitiated
        case intraBankSettled
        case latePayment
        case latePaymentReversal
        case lossWriteOff
        case provisionalCredit
        case provisionalCreditReversal
        case service
        case `return`
        case returnReversal
        case transfer
        case transferInsufficientFunds
        case returnedPayment
        case returnedPaymentReversal
        case lithicNetworkPayment
        case lithicProgramTransfer
        case bankProgramTransfer
        case annual
        case annualReversal
        case quarterly
        case quarterlyReversal
        case monthly
        case monthlyReversal
        case accountToAccount
        case stablecoinReceived
        case stablecoinInitiated
        case stablecoinReviewed
        case stablecoinSent
        case stablecoinSettled
        case stablecoinRejected
        case instanceToInstance
        case other(String)
    }
}
