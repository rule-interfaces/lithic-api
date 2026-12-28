public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeV1: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reason: Lithic.DisputeV1.Reason
        public var status: Lithic.DisputeV1.Status
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var arbitrationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerNote: String?
        public var networkClaimIds: [String]?
        public var networkFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var networkReasonCode: String?
        public var prearbitrationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var primaryClaimId: String?
        public var representmentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resolutionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resolutionNote: String?
        public var resolutionReason: Lithic.DisputeV1.ResolutionReason?

        public init(
            amount: Int64,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            reason: Lithic.DisputeV1.Reason,
            status: Lithic.DisputeV1.Status,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            arbitrationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerNote: String? = nil,
            networkClaimIds: [String]? = nil,
            networkFiledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            networkReasonCode: String? = nil,
            prearbitrationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            primaryClaimId: String? = nil,
            representmentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resolutionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resolutionNote: String? = nil,
            resolutionReason: Lithic.DisputeV1.ResolutionReason? = nil
        ) {
            self.amount = amount
            self.created = created
            self.reason = reason
            self.status = status
            self.token = token
            self.transactionToken = transactionToken
            self.arbitrationDate = arbitrationDate
            self.customerFiledDate = customerFiledDate
            self.customerNote = customerNote
            self.networkClaimIds = networkClaimIds
            self.networkFiledDate = networkFiledDate
            self.networkReasonCode = networkReasonCode
            self.prearbitrationDate = prearbitrationDate
            self.primaryClaimId = primaryClaimId
            self.representmentDate = representmentDate
            self.resolutionDate = resolutionDate
            self.resolutionNote = resolutionNote
            self.resolutionReason = resolutionReason
        }
    }
}

extension Lithic.DisputeV1.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ATM_CASH_MISDISPENSE": .atmCashMisdispense
            case "CANCELLED": .cancelled
            case "DUPLICATED": .duplicated
            case "FRAUD_CARD_NOT_PRESENT": .fraudCardNotPresent
            case "FRAUD_CARD_PRESENT": .fraudCardPresent
            case "FRAUD_OTHER": .fraudOther
            case "GOODS_SERVICES_NOT_AS_DESCRIBED": .goodsServicesNotAsDescribed
            case "GOODS_SERVICES_NOT_RECEIVED": .goodsServicesNotReceived
            case "INCORRECT_AMOUNT": .incorrectAmount
            case "MISSING_AUTH": .missingAuth
            case "OTHER": .other
            case "PROCESSING_ERROR": .processingError
            case "RECURRING_TRANSACTION_NOT_CANCELLED": .recurringTransactionNotCancelled
            case "REFUND_NOT_PROCESSED": .refundNotProcessed
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmCashMisdispense: "ATM_CASH_MISDISPENSE"
        case .cancelled: "CANCELLED"
        case .duplicated: "DUPLICATED"
        case .fraudCardNotPresent: "FRAUD_CARD_NOT_PRESENT"
        case .fraudCardPresent: "FRAUD_CARD_PRESENT"
        case .fraudOther: "FRAUD_OTHER"
        case .goodsServicesNotAsDescribed: "GOODS_SERVICES_NOT_AS_DESCRIBED"
        case .goodsServicesNotReceived: "GOODS_SERVICES_NOT_RECEIVED"
        case .incorrectAmount: "INCORRECT_AMOUNT"
        case .missingAuth: "MISSING_AUTH"
        case .other: "OTHER"
        case .processingError: "PROCESSING_ERROR"
        case .recurringTransactionNotCancelled: "RECURRING_TRANSACTION_NOT_CANCELLED"
        case .refundNotProcessed: "REFUND_NOT_PROCESSED"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.DisputeV1.ResolutionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CASE_LOST": .caseLost
            case "NETWORK_REJECTED": .networkRejected
            case "NO_DISPUTE_RIGHTS_3DS": .noDisputeRights3Ds
            case "NO_DISPUTE_RIGHTS_BELOW_THRESHOLD": .noDisputeRightsBelowThreshold
            case "NO_DISPUTE_RIGHTS_CONTACTLESS": .noDisputeRightsContactless
            case "NO_DISPUTE_RIGHTS_HYBRID": .noDisputeRightsHybrid
            case "NO_DISPUTE_RIGHTS_MAX_CHARGEBACKS": .noDisputeRightsMaxChargebacks
            case "NO_DISPUTE_RIGHTS_OTHER": .noDisputeRightsOther
            case "PAST_FILING_DATE": .pastFilingDate
            case "PREARBITRATION_REJECTED": .prearbitrationRejected
            case "PROCESSOR_REJECTED_OTHER": .processorRejectedOther
            case "REFUNDED": .refunded
            case "REFUNDED_AFTER_CHARGEBACK": .refundedAfterChargeback
            case "WITHDRAWN": .withdrawn
            case "WON_ARBITRATION": .wonArbitration
            case "WON_FIRST_CHARGEBACK": .wonFirstChargeback
            case "WON_PREARBITRATION": .wonPrearbitration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .caseLost: "CASE_LOST"
        case .networkRejected: "NETWORK_REJECTED"
        case .noDisputeRights3Ds: "NO_DISPUTE_RIGHTS_3DS"
        case .noDisputeRightsBelowThreshold: "NO_DISPUTE_RIGHTS_BELOW_THRESHOLD"
        case .noDisputeRightsContactless: "NO_DISPUTE_RIGHTS_CONTACTLESS"
        case .noDisputeRightsHybrid: "NO_DISPUTE_RIGHTS_HYBRID"
        case .noDisputeRightsMaxChargebacks: "NO_DISPUTE_RIGHTS_MAX_CHARGEBACKS"
        case .noDisputeRightsOther: "NO_DISPUTE_RIGHTS_OTHER"
        case .pastFilingDate: "PAST_FILING_DATE"
        case .prearbitrationRejected: "PREARBITRATION_REJECTED"
        case .processorRejectedOther: "PROCESSOR_REJECTED_OTHER"
        case .refunded: "REFUNDED"
        case .refundedAfterChargeback: "REFUNDED_AFTER_CHARGEBACK"
        case .withdrawn: "WITHDRAWN"
        case .wonArbitration: "WON_ARBITRATION"
        case .wonFirstChargeback: "WON_FIRST_CHARGEBACK"
        case .wonPrearbitration: "WON_PREARBITRATION"
        case .other(let value): value
        }
    }
}

extension Lithic.DisputeV1.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARBITRATION": .arbitration
            case "CASE_CLOSED": .caseClosed
            case "CASE_WON": .caseWon
            case "NEW": .new
            case "PENDING_CUSTOMER": .pendingCustomer
            case "PREARBITRATION": .prearbitration
            case "REPRESENTMENT": .representment
            case "SUBMITTED": .submitted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arbitration: "ARBITRATION"
        case .caseClosed: "CASE_CLOSED"
        case .caseWon: "CASE_WON"
        case .new: "NEW"
        case .pendingCustomer: "PENDING_CUSTOMER"
        case .prearbitration: "PREARBITRATION"
        case .representment: "REPRESENTMENT"
        case .submitted: "SUBMITTED"
        case .other(let value): value
        }
    }
}

extension Lithic.DisputeV1 {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmCashMisdispense
        case cancelled
        case duplicated
        case fraudCardNotPresent
        case fraudCardPresent
        case fraudOther
        case goodsServicesNotAsDescribed
        case goodsServicesNotReceived
        case incorrectAmount
        case missingAuth
        case other
        case processingError
        case recurringTransactionNotCancelled
        case refundNotProcessed
        case otherValue(String)
    }
}

extension Lithic.DisputeV1 {
    public enum ResolutionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case caseLost
        case networkRejected
        case noDisputeRights3Ds
        case noDisputeRightsBelowThreshold
        case noDisputeRightsContactless
        case noDisputeRightsHybrid
        case noDisputeRightsMaxChargebacks
        case noDisputeRightsOther
        case pastFilingDate
        case prearbitrationRejected
        case processorRejectedOther
        case refunded
        case refundedAfterChargeback
        case withdrawn
        case wonArbitration
        case wonFirstChargeback
        case wonPrearbitration
        case other(String)
    }
}

extension Lithic.DisputeV1 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arbitration
        case caseClosed
        case caseWon
        case new
        case pendingCustomer
        case prearbitration
        case representment
        case submitted
        case other(String)
    }
}
