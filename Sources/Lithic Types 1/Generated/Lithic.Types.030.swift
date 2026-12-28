public import Coder
public import IETF_RFC_3339
public import IETF_RFC_4291
public import IETF_RFC_791
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        public var authenticationResult: Lithic.Authentication.AuthenticationResult
        public var cardExpiryCheck: Lithic.Authentication.CardExpiryCheck
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cardholder: Lithic.Authentication.Cardholder
        public var channel: Lithic.Authentication.Channel
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var merchant: Lithic.Authentication.Merchant
        public var messageCategory: Lithic.Authentication.MessageCategory
        public var threeDsRequestorChallengeIndicator: Lithic.Authentication.ThreeDsRequestorChallengeIndicator
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var accountType: Lithic.Authentication.AccountType?
        public var additionalData: Lithic.Authentication.AdditionalData?
        public var app: Lithic.Authentication.App?
        public var authenticationRequestType: Lithic.Authentication.AuthenticationRequestType?
        public var browser: Lithic.Authentication.Browser?
        public var challengeMetadata: Lithic.Authentication.ChallengeMetadata?
        public var challengeOrchestratedBy: Lithic.Authentication.ChallengeOrchestratedBy?
        public var decisionMadeBy: Lithic.Authentication.DecisionMadeBy?
        public var psd2Context: Lithic.Authentication.Psd2Context?
        public var threeRiRequestType: Lithic.Authentication.ThreeRiRequestType?
        public var transaction: Lithic.Authentication.Transaction?

        @inline(never)
        public init(
            authenticationResult: Lithic.Authentication.AuthenticationResult,
            cardExpiryCheck: Lithic.Authentication.CardExpiryCheck,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cardholder: Lithic.Authentication.Cardholder,
            channel: Lithic.Authentication.Channel,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchant: Lithic.Authentication.Merchant,
            messageCategory: Lithic.Authentication.MessageCategory,
            threeDsRequestorChallengeIndicator: Lithic.Authentication.ThreeDsRequestorChallengeIndicator,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accountType: Lithic.Authentication.AccountType? = nil,
            additionalData: Lithic.Authentication.AdditionalData? = nil,
            app: Lithic.Authentication.App? = nil,
            authenticationRequestType: Lithic.Authentication.AuthenticationRequestType? = nil,
            browser: Lithic.Authentication.Browser? = nil,
            challengeMetadata: Lithic.Authentication.ChallengeMetadata? = nil,
            challengeOrchestratedBy: Lithic.Authentication.ChallengeOrchestratedBy? = nil,
            decisionMadeBy: Lithic.Authentication.DecisionMadeBy? = nil,
            psd2Context: Lithic.Authentication.Psd2Context? = nil,
            threeRiRequestType: Lithic.Authentication.ThreeRiRequestType? = nil,
            transaction: Lithic.Authentication.Transaction? = nil
        ) {
            self.authenticationResult = authenticationResult
            self.cardExpiryCheck = cardExpiryCheck
            self.cardToken = cardToken
            self.cardholder = cardholder
            self.channel = channel
            self.created = created
            self.merchant = merchant
            self.messageCategory = messageCategory
            self.threeDsRequestorChallengeIndicator = threeDsRequestorChallengeIndicator
            self.token = token
            self.updated = updated
            self.accountType = accountType
            self.additionalData = additionalData
            self.app = app
            self.authenticationRequestType = authenticationRequestType
            self.browser = browser
            self.challengeMetadata = challengeMetadata
            self.challengeOrchestratedBy = challengeOrchestratedBy
            self.decisionMadeBy = decisionMadeBy
            self.psd2Context = psd2Context
            self.threeRiRequestType = threeRiRequestType
            self.transaction = transaction
        }
    }
}

extension Lithic.Authentication.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            case "NOT_APPLICABLE": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .notApplicable: "NOT_APPLICABLE"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.AdditionalData.NetworkDecision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOW_RISK": .lowRisk
            case "NOT_LOW_RISK": .notLowRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lowRisk: "LOW_RISK"
        case .notLowRisk: "NOT_LOW_RISK"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.AdditionalData {
    public enum NetworkDecision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lowRisk
        case notLowRisk
        case other(String)
    }
}

extension Lithic.Authentication.AuthenticationRequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD_CARD": .addCard
            case "BILLING_AGREEMENT": .billingAgreement
            case "DELAYED_SHIPMENT": .delayedShipment
            case "EMV_TOKEN_CARDHOLDER_VERIFICATION": .emvTokenCardholderVerification
            case "INSTALLMENT_TRANSACTION": .installmentTransaction
            case "MAINTAIN_CARD": .maintainCard
            case "PAYMENT_TRANSACTION": .paymentTransaction
            case "RECURRING_TRANSACTION": .recurringTransaction
            case "SPLIT_PAYMENT": .splitPayment
            case "SPLIT_SHIPMENT": .splitShipment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addCard: "ADD_CARD"
        case .billingAgreement: "BILLING_AGREEMENT"
        case .delayedShipment: "DELAYED_SHIPMENT"
        case .emvTokenCardholderVerification: "EMV_TOKEN_CARDHOLDER_VERIFICATION"
        case .installmentTransaction: "INSTALLMENT_TRANSACTION"
        case .maintainCard: "MAINTAIN_CARD"
        case .paymentTransaction: "PAYMENT_TRANSACTION"
        case .recurringTransaction: "RECURRING_TRANSACTION"
        case .splitPayment: "SPLIT_PAYMENT"
        case .splitShipment: "SPLIT_SHIPMENT"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.AuthenticationResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECLINE": .decline
            case "SUCCESS": .success
            case "PENDING_CHALLENGE": .pendingChallenge
            case "PENDING_DECISION": .pendingDecision
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decline: "DECLINE"
        case .success: "SUCCESS"
        case .pendingChallenge: "PENDING_CHALLENGE"
        case .pendingDecision: "PENDING_DECISION"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Browser.Ip {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.Authentication.Browser {
    public enum Ip: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(JSON)
    }
}

extension Lithic.Authentication.CardExpiryCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MATCH": .match
            case "MISMATCH": .mismatch
            case "NOT_PRESENT": .notPresent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "MATCH"
        case .mismatch: "MISMATCH"
        case .notPresent: "NOT_PRESENT"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Cardholder.AddressOnFileMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MATCH": .match
            case "MATCH_ADDRESS_ONLY": .matchAddressOnly
            case "MATCH_ZIP_ONLY": .matchZipOnly
            case "MISMATCH": .mismatch
            case "NOT_PRESENT": .notPresent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "MATCH"
        case .matchAddressOnly: "MATCH_ADDRESS_ONLY"
        case .matchZipOnly: "MATCH_ZIP_ONLY"
        case .mismatch: "MISMATCH"
        case .notPresent: "NOT_PRESENT"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Cardholder {
    public enum AddressOnFileMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case matchAddressOnly
        case matchZipOnly
        case mismatch
        case notPresent
        case other(String)
    }
}

extension Lithic.Authentication.Cardholder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var address3: String?
        public var city: String?
        public var country: String?
        public var postalCode: String?

        public init(address1: String? = nil, address2: String? = nil, address3: String? = nil, city: String? = nil, country: String? = nil, postalCode: String? = nil) {
            self.address1 = address1
            self.address2 = address2
            self.address3 = address3
            self.city = city
            self.country = country
            self.postalCode = postalCode
        }
    }
}

extension Lithic.Authentication.Cardholder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var address3: String?
        public var city: String?
        public var country: String?
        public var postalCode: String?

        public init(address1: String? = nil, address2: String? = nil, address3: String? = nil, city: String? = nil, country: String? = nil, postalCode: String? = nil) {
            self.address1 = address1
            self.address2 = address2
            self.address3 = address3
            self.city = city
            self.country = country
            self.postalCode = postalCode
        }
    }
}

extension Lithic.Authentication.ChallengeMetadata.MethodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SMS_OTP": .smsOtp
            case "OUT_OF_BAND": .outOfBand
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .smsOtp: "SMS_OTP"
        case .outOfBand: "OUT_OF_BAND"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.ChallengeMetadata.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "PENDING": .pending
            case "SMS_DELIVERY_FAILED": .smsDeliveryFailed
            case "CARDHOLDER_TIMEOUT": .cardholderTimeout
            case "CANCELED_VIA_CHALLENGE_UI": .canceledViaChallengeUi
            case "CANCELED_OOB": .canceledOob
            case "ATTEMPTS_EXCEEDED": .attemptsExceeded
            case "ABORTED": .aborted
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .pending: "PENDING"
        case .smsDeliveryFailed: "SMS_DELIVERY_FAILED"
        case .cardholderTimeout: "CARDHOLDER_TIMEOUT"
        case .canceledViaChallengeUi: "CANCELED_VIA_CHALLENGE_UI"
        case .canceledOob: "CANCELED_OOB"
        case .attemptsExceeded: "ATTEMPTS_EXCEEDED"
        case .aborted: "ABORTED"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.ChallengeMetadata {
    public enum MethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case smsOtp
        case outOfBand
        case other(String)
    }
}

extension Lithic.Authentication.ChallengeMetadata {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case pending
        case smsDeliveryFailed
        case cardholderTimeout
        case canceledViaChallengeUi
        case canceledOob
        case attemptsExceeded
        case aborted
        case error
        case other(String)
    }
}

extension Lithic.Authentication.ChallengeOrchestratedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LITHIC": .lithic
            case "CUSTOMER": .customer
            case "NO_CHALLENGE": .noChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lithic: "LITHIC"
        case .customer: "CUSTOMER"
        case .noChallenge: "NO_CHALLENGE"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_BASED": .appBased
            case "BROWSER": .browser
            case "THREE_DS_REQUESTOR_INITIATED": .threeDsRequestorInitiated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appBased: "APP_BASED"
        case .browser: "BROWSER"
        case .threeDsRequestorInitiated: "THREE_DS_REQUESTOR_INITIATED"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.DecisionMadeBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LITHIC_RULES": .lithicRules
            case "LITHIC_DEFAULT": .lithicDefault
            case "CUSTOMER_RULES": .customerRules
            case "CUSTOMER_ENDPOINT": .customerEndpoint
            case "NETWORK": .network
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lithicRules: "LITHIC_RULES"
        case .lithicDefault: "LITHIC_DEFAULT"
        case .customerRules: "CUSTOMER_RULES"
        case .customerEndpoint: "CUSTOMER_ENDPOINT"
        case .network: "NETWORK"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Merchant.RiskIndicator.DeliveryTimeFrame {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ELECTRONIC_DELIVERY": .electronicDelivery
            case "OVERNIGHT_SHIPPING": .overnightShipping
            case "SAME_DAY_SHIPPING": .sameDayShipping
            case "TWO_DAY_OR_MORE_SHIPPING": .twoDayOrMoreShipping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .electronicDelivery: "ELECTRONIC_DELIVERY"
        case .overnightShipping: "OVERNIGHT_SHIPPING"
        case .sameDayShipping: "SAME_DAY_SHIPPING"
        case .twoDayOrMoreShipping: "TWO_DAY_OR_MORE_SHIPPING"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Merchant.RiskIndicator.OrderAvailability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FUTURE_AVAILABILITY": .futureAvailability
            case "MERCHANDISE_AVAILABLE": .merchandiseAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .futureAvailability: "FUTURE_AVAILABILITY"
        case .merchandiseAvailable: "MERCHANDISE_AVAILABLE"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Merchant.RiskIndicator.ReorderItems {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIRST_TIME_ORDERED": .firstTimeOrdered
            case "REORDERED": .reordered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstTimeOrdered: "FIRST_TIME_ORDERED"
        case .reordered: "REORDERED"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Merchant.RiskIndicator.ShippingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIGITAL_GOODS": .digitalGoods
            case "LOCKER_DELIVERY": .lockerDelivery
            case "OTHER": .other
            case "PICK_UP_AND_GO_DELIVERY": .pickUpAndGoDelivery
            case "SHIP_TO_BILLING_ADDRESS": .shipToBillingAddress
            case "SHIP_TO_NON_BILLING_ADDRESS": .shipToNonBillingAddress
            case "SHIP_TO_OTHER_VERIFIED_ADDRESS": .shipToOtherVerifiedAddress
            case "SHIP_TO_STORE": .shipToStore
            case "TRAVEL_AND_EVENT_TICKETS": .travelAndEventTickets
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalGoods: "DIGITAL_GOODS"
        case .lockerDelivery: "LOCKER_DELIVERY"
        case .other: "OTHER"
        case .pickUpAndGoDelivery: "PICK_UP_AND_GO_DELIVERY"
        case .shipToBillingAddress: "SHIP_TO_BILLING_ADDRESS"
        case .shipToNonBillingAddress: "SHIP_TO_NON_BILLING_ADDRESS"
        case .shipToOtherVerifiedAddress: "SHIP_TO_OTHER_VERIFIED_ADDRESS"
        case .shipToStore: "SHIP_TO_STORE"
        case .travelAndEventTickets: "TRAVEL_AND_EVENT_TICKETS"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.Authentication.Merchant.RiskIndicator {
    public enum DeliveryTimeFrame: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case electronicDelivery
        case overnightShipping
        case sameDayShipping
        case twoDayOrMoreShipping
        case other(String)
    }
}

extension Lithic.Authentication.Merchant.RiskIndicator {
    public enum OrderAvailability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case futureAvailability
        case merchandiseAvailable
        case other(String)
    }
}

extension Lithic.Authentication.Merchant.RiskIndicator {
    public enum ReorderItems: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstTimeOrdered
        case reordered
        case other(String)
    }
}

extension Lithic.Authentication.Merchant.RiskIndicator {
    public enum ShippingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalGoods
        case lockerDelivery
        case other
        case pickUpAndGoDelivery
        case shipToBillingAddress
        case shipToNonBillingAddress
        case shipToOtherVerifiedAddress
        case shipToStore
        case travelAndEventTickets
        case otherValue(String)
    }
}

extension Lithic.Authentication.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskIndicator: Hashable, Sendable, JSON.Coded {
        public var deliveryEmailAddress: String?
        public var deliveryTimeFrame: Lithic.Authentication.Merchant.RiskIndicator.DeliveryTimeFrame?
        public var giftCardAmount: Int64?
        public var giftCardCount: Int64?
        public var giftCardCurrency: String?
        public var orderAvailability: Lithic.Authentication.Merchant.RiskIndicator.OrderAvailability?
        public var preOrderAvailableDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reorderItems: Lithic.Authentication.Merchant.RiskIndicator.ReorderItems?
        public var shippingMethod: Lithic.Authentication.Merchant.RiskIndicator.ShippingMethod?

        public init(
            deliveryEmailAddress: String? = nil,
            deliveryTimeFrame: Lithic.Authentication.Merchant.RiskIndicator.DeliveryTimeFrame? = nil,
            giftCardAmount: Int64? = nil,
            giftCardCount: Int64? = nil,
            giftCardCurrency: String? = nil,
            orderAvailability: Lithic.Authentication.Merchant.RiskIndicator.OrderAvailability? = nil,
            preOrderAvailableDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reorderItems: Lithic.Authentication.Merchant.RiskIndicator.ReorderItems? = nil,
            shippingMethod: Lithic.Authentication.Merchant.RiskIndicator.ShippingMethod? = nil
        ) {
            self.deliveryEmailAddress = deliveryEmailAddress
            self.deliveryTimeFrame = deliveryTimeFrame
            self.giftCardAmount = giftCardAmount
            self.giftCardCount = giftCardCount
            self.giftCardCurrency = giftCardCurrency
            self.orderAvailability = orderAvailability
            self.preOrderAvailableDate = preOrderAvailableDate
            self.reorderItems = reorderItems
            self.shippingMethod = shippingMethod
        }
    }
}

extension Lithic.Authentication.MessageCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NON_PAYMENT_AUTHENTICATION": .nonPaymentAuthentication
            case "PAYMENT_AUTHENTICATION": .paymentAuthentication
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonPaymentAuthentication: "NON_PAYMENT_AUTHENTICATION"
        case .paymentAuthentication: "PAYMENT_AUTHENTICATION"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Psd2Context.AcquirerExemption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "TRANSACTION_RISK_ANALYSIS": .transactionRiskAnalysis
            case "LOW_VALUE": .lowValue
            case "RECURRING_PAYMENT": .recurringPayment
            case "MERCHANT_INITIATED_TRANSACTION": .merchantInitiatedTransaction
            case "TRUSTED_BENEFICIARY": .trustedBeneficiary
            case "STRONG_CUSTOMER_AUTHENTICATION_DELEGATION": .strongCustomerAuthenticationDelegation
            case "SECURE_CORPORATE_PAYMENT": .secureCorporatePayment
            case "AUTHENTICATION_OUTAGE_EXCEPTION": .authenticationOutageException
            case "BUNDLED": .bundled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .transactionRiskAnalysis: "TRANSACTION_RISK_ANALYSIS"
        case .lowValue: "LOW_VALUE"
        case .recurringPayment: "RECURRING_PAYMENT"
        case .merchantInitiatedTransaction: "MERCHANT_INITIATED_TRANSACTION"
        case .trustedBeneficiary: "TRUSTED_BENEFICIARY"
        case .strongCustomerAuthenticationDelegation: "STRONG_CUSTOMER_AUTHENTICATION_DELEGATION"
        case .secureCorporatePayment: "SECURE_CORPORATE_PAYMENT"
        case .authenticationOutageException: "AUTHENTICATION_OUTAGE_EXCEPTION"
        case .bundled: "BUNDLED"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Psd2Context.LithicExemptionValidation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "REJECTED": .rejected
            case "NOT_VALIDATED": .notValidated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .rejected: "REJECTED"
        case .notValidated: "NOT_VALIDATED"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Psd2Context {
    public enum AcquirerExemption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case transactionRiskAnalysis
        case lowValue
        case recurringPayment
        case merchantInitiatedTransaction
        case trustedBeneficiary
        case strongCustomerAuthenticationDelegation
        case secureCorporatePayment
        case authenticationOutageException
        case bundled
        case other(String)
    }
}

extension Lithic.Authentication.Psd2Context {
    public enum LithicExemptionValidation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case rejected
        case notValidated
        case other(String)
    }
}

extension Lithic.Authentication.ThreeDsRequestorChallengeIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_PREFERENCE": .noPreference
            case "NO_CHALLENGE_REQUESTED": .noChallengeRequested
            case "CHALLENGE_PREFERENCE": .challengePreference
            case "CHALLENGE_MANDATE": .challengeMandate
            case "NO_CHALLENGE_RISK_ALREADY_ASSESSED": .noChallengeRiskAlreadyAssessed
            case "DATA_SHARE_ONLY": .dataShareOnly
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPreference: "NO_PREFERENCE"
        case .noChallengeRequested: "NO_CHALLENGE_REQUESTED"
        case .challengePreference: "CHALLENGE_PREFERENCE"
        case .challengeMandate: "CHALLENGE_MANDATE"
        case .noChallengeRiskAlreadyAssessed: "NO_CHALLENGE_RISK_ALREADY_ASSESSED"
        case .dataShareOnly: "DATA_SHARE_ONLY"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.Authentication.ThreeRiRequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT_VERIFICATION": .accountVerification
            case "ADD_CARD": .addCard
            case "BILLING_AGREEMENT": .billingAgreement
            case "CARD_SECURITY_CODE_STATUS_CHECK": .cardSecurityCodeStatusCheck
            case "DELAYED_SHIPMENT": .delayedShipment
            case "DEVICE_BINDING_STATUS_CHECK": .deviceBindingStatusCheck
            case "INSTALLMENT_TRANSACTION": .installmentTransaction
            case "MAIL_ORDER": .mailOrder
            case "MAINTAIN_CARD_INFO": .maintainCardInfo
            case "OTHER_PAYMENT": .otherPayment
            case "RECURRING_TRANSACTION": .recurringTransaction
            case "SPLIT_PAYMENT": .splitPayment
            case "SPLIT_SHIPMENT": .splitShipment
            case "TELEPHONE_ORDER": .telephoneOrder
            case "TOP_UP": .topUp
            case "TRUST_LIST_STATUS_CHECK": .trustListStatusCheck
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountVerification: "ACCOUNT_VERIFICATION"
        case .addCard: "ADD_CARD"
        case .billingAgreement: "BILLING_AGREEMENT"
        case .cardSecurityCodeStatusCheck: "CARD_SECURITY_CODE_STATUS_CHECK"
        case .delayedShipment: "DELAYED_SHIPMENT"
        case .deviceBindingStatusCheck: "DEVICE_BINDING_STATUS_CHECK"
        case .installmentTransaction: "INSTALLMENT_TRANSACTION"
        case .mailOrder: "MAIL_ORDER"
        case .maintainCardInfo: "MAINTAIN_CARD_INFO"
        case .otherPayment: "OTHER_PAYMENT"
        case .recurringTransaction: "RECURRING_TRANSACTION"
        case .splitPayment: "SPLIT_PAYMENT"
        case .splitShipment: "SPLIT_SHIPMENT"
        case .telephoneOrder: "TELEPHONE_ORDER"
        case .topUp: "TOP_UP"
        case .trustListStatusCheck: "TRUST_LIST_STATUS_CHECK"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Transaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT_FUNDING": .accountFunding
            case "CHECK_ACCEPTANCE": .checkAcceptance
            case "GOODS_SERVICE_PURCHASE": .goodsServicePurchase
            case "PREPAID_ACTIVATION_AND_LOAD": .prepaidActivationAndLoad
            case "QUASI_CASH_TRANSACTION": .quasiCashTransaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountFunding: "ACCOUNT_FUNDING"
        case .checkAcceptance: "CHECK_ACCEPTANCE"
        case .goodsServicePurchase: "GOODS_SERVICE_PURCHASE"
        case .prepaidActivationAndLoad: "PREPAID_ACTIVATION_AND_LOAD"
        case .quasiCashTransaction: "QUASI_CASH_TRANSACTION"
        case .other(let value): value
        }
    }
}

extension Lithic.Authentication.Transaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountFunding
        case checkAcceptance
        case goodsServicePurchase
        case prepaidActivationAndLoad
        case quasiCashTransaction
        case other(String)
    }
}

extension Lithic.Authentication {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case notApplicable
        case other(String)
    }
}

extension Lithic.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalData: Hashable, Sendable, JSON.Coded {
        public var networkDecision: Lithic.Authentication.AdditionalData.NetworkDecision?
        public var networkRiskScore: Int64?

        public init(networkDecision: Lithic.Authentication.AdditionalData.NetworkDecision? = nil, networkRiskScore: Int64? = nil) {
            self.networkDecision = networkDecision
            self.networkRiskScore = networkRiskScore
        }
    }
}

extension Lithic.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var deviceInfo: String?
        public var ip: String?
        public var platform: String?
        public var device: String?
        public var os: String?
        public var locale: String?
        public var timeZone: String?
        public var screenWidth: Int64?
        public var screenHeight: Int64?
        public var latitude: Double?
        public var longitude: Double?

        public init(
            deviceInfo: String? = nil,
            ip: String? = nil,
            platform: String? = nil,
            device: String? = nil,
            os: String? = nil,
            locale: String? = nil,
            timeZone: String? = nil,
            screenWidth: Int64? = nil,
            screenHeight: Int64? = nil,
            latitude: Double? = nil,
            longitude: Double? = nil
        ) {
            self.deviceInfo = deviceInfo
            self.ip = ip
            self.platform = platform
            self.device = device
            self.os = os
            self.locale = locale
            self.timeZone = timeZone
            self.screenWidth = screenWidth
            self.screenHeight = screenHeight
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension Lithic.Authentication {
    public enum AuthenticationRequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addCard
        case billingAgreement
        case delayedShipment
        case emvTokenCardholderVerification
        case installmentTransaction
        case maintainCard
        case paymentTransaction
        case recurringTransaction
        case splitPayment
        case splitShipment
        case other(String)
    }
}

extension Lithic.Authentication {
    public enum AuthenticationResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decline
        case success
        case pendingChallenge
        case pendingDecision
        case other(String)
    }
}

extension Lithic.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Browser: Hashable, Sendable, JSON.Coded {
        public var acceptHeader: String?
        public var ip: Lithic.Authentication.Browser.Ip?
        public var javaEnabled: Bool?
        public var javascriptEnabled: Bool?
        public var language: String?
        public var timeZone: String?
        public var userAgent: String?

        public init(
            acceptHeader: String? = nil,
            ip: Lithic.Authentication.Browser.Ip? = nil,
            javaEnabled: Bool? = nil,
            javascriptEnabled: Bool? = nil,
            language: String? = nil,
            timeZone: String? = nil,
            userAgent: String? = nil
        ) {
            self.acceptHeader = acceptHeader
            self.ip = ip
            self.javaEnabled = javaEnabled
            self.javascriptEnabled = javascriptEnabled
            self.language = language
            self.timeZone = timeZone
            self.userAgent = userAgent
        }
    }
}

extension Lithic.Authentication {
    public enum CardExpiryCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case mismatch
        case notPresent
        case other(String)
    }
}

extension Lithic.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cardholder: Hashable, Sendable, JSON.Coded {
        public var addressMatch: Bool?
        public var addressOnFileMatch: Lithic.Authentication.Cardholder.AddressOnFileMatch?
        public var billingAddress: Lithic.Authentication.Cardholder.BillingAddress?
        public var email: String?
        public var name: String?
        public var phoneNumberHome: String?
        public var phoneNumberMobile: String?
        public var phoneNumberWork: String?
        public var shippingAddress: Lithic.Authentication.Cardholder.ShippingAddress?

        public init(
            addressMatch: Bool? = nil,
            addressOnFileMatch: Lithic.Authentication.Cardholder.AddressOnFileMatch? = nil,
            billingAddress: Lithic.Authentication.Cardholder.BillingAddress? = nil,
            email: String? = nil,
            name: String? = nil,
            phoneNumberHome: String? = nil,
            phoneNumberMobile: String? = nil,
            phoneNumberWork: String? = nil,
            shippingAddress: Lithic.Authentication.Cardholder.ShippingAddress? = nil
        ) {
            self.addressMatch = addressMatch
            self.addressOnFileMatch = addressOnFileMatch
            self.billingAddress = billingAddress
            self.email = email
            self.name = name
            self.phoneNumberHome = phoneNumberHome
            self.phoneNumberMobile = phoneNumberMobile
            self.phoneNumberWork = phoneNumberWork
            self.shippingAddress = shippingAddress
        }
    }
}

extension Lithic.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChallengeMetadata: Hashable, Sendable, JSON.Coded {
        public var methodType: Lithic.Authentication.ChallengeMetadata.MethodType
        public var status: Lithic.Authentication.ChallengeMetadata.Status
        public var phoneNumber: String?

        public init(methodType: Lithic.Authentication.ChallengeMetadata.MethodType, status: Lithic.Authentication.ChallengeMetadata.Status, phoneNumber: String? = nil) {
            self.methodType = methodType
            self.status = status
            self.phoneNumber = phoneNumber
        }
    }
}

extension Lithic.Authentication {
    public enum ChallengeOrchestratedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lithic
        case customer
        case noChallenge
        case other(String)
    }
}

extension Lithic.Authentication {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appBased
        case browser
        case threeDsRequestorInitiated
        case other(String)
    }
}

extension Lithic.Authentication {
    public enum DecisionMadeBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lithicRules
        case lithicDefault
        case customerRules
        case customerEndpoint
        case network
        case unknown
        case other(String)
    }
}

extension Lithic.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        public var riskIndicator: Lithic.Authentication.Merchant.RiskIndicator
        public var country: String?
        public var id: String?
        public var mcc: String?
        public var name: String?

        public init(riskIndicator: Lithic.Authentication.Merchant.RiskIndicator, country: String? = nil, id: String? = nil, mcc: String? = nil, name: String? = nil) {
            self.riskIndicator = riskIndicator
            self.country = country
            self.id = id
            self.mcc = mcc
            self.name = name
        }
    }
}

extension Lithic.Authentication {
    public enum MessageCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonPaymentAuthentication
        case paymentAuthentication
        case other(String)
    }
}

extension Lithic.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Psd2Context: Hashable, Sendable, JSON.Coded {
        public var acquirerExemption: Lithic.Authentication.Psd2Context.AcquirerExemption?
        public var lithicExemptionValidation: Lithic.Authentication.Psd2Context.LithicExemptionValidation?

        public init(acquirerExemption: Lithic.Authentication.Psd2Context.AcquirerExemption? = nil, lithicExemptionValidation: Lithic.Authentication.Psd2Context.LithicExemptionValidation? = nil) {
            self.acquirerExemption = acquirerExemption
            self.lithicExemptionValidation = lithicExemptionValidation
        }
    }
}

extension Lithic.Authentication {
    public enum ThreeDsRequestorChallengeIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPreference
        case noChallengeRequested
        case challengePreference
        case challengeMandate
        case noChallengeRiskAlreadyAssessed
        case dataShareOnly
        case other
        case otherValue(String)
    }
}

extension Lithic.Authentication {
    public enum ThreeRiRequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountVerification
        case addCard
        case billingAgreement
        case cardSecurityCodeStatusCheck
        case delayedShipment
        case deviceBindingStatusCheck
        case installmentTransaction
        case mailOrder
        case maintainCardInfo
        case otherPayment
        case recurringTransaction
        case splitPayment
        case splitShipment
        case telephoneOrder
        case topUp
        case trustListStatusCheck
        case other(String)
    }
}

extension Lithic.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var currency: String
        public var currencyExponent: Double
        public var dateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var cardholderAmount: Double?
        public var type: Lithic.Authentication.Transaction.TypeValue?

        public init(
            amount: Double,
            currency: String,
            currencyExponent: Double,
            dateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cardholderAmount: Double? = nil,
            type: Lithic.Authentication.Transaction.TypeValue? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.currencyExponent = currencyExponent
            self.dateTime = dateTime
            self.cardholderAmount = cardholderAmount
            self.type = type
        }
    }
}
