public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleFeature: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Lithic.RuleFeature.TypeValue
        public var scope: Lithic.RuleFeature.Scope?
        public var period: Lithic.VelocityLimitPeriod?
        public var filters: Lithic.RuleFeature.Filters?

        public init(name: String, type: Lithic.RuleFeature.TypeValue, scope: Lithic.RuleFeature.Scope? = nil, period: Lithic.VelocityLimitPeriod? = nil, filters: Lithic.RuleFeature.Filters? = nil) {
            self.name = name
            self.type = type
            self.scope = scope
            self.period = period
            self.filters = filters
        }
    }
}

extension Lithic.RuleFeature.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION": .authorization
            case "AUTHENTICATION": .authentication
            case "TOKENIZATION": .tokenization
            case "ACH_RECEIPT": .achReceipt
            case "CARD_TRANSACTION": .cardTransaction
            case "ACH_PAYMENT": .achPayment
            case "EXTERNAL_BANK_ACCOUNT": .externalBankAccount
            case "CARD": .card
            case "ACCOUNT_HOLDER": .accountHolder
            case "IP_METADATA": .ipMetadata
            case "SPEND_VELOCITY": .spendVelocity
            case "PAYMENT_VELOCITY": .paymentVelocity
            case "TRANSACTION_HISTORY_SIGNALS": .transactionHistorySignals
            case "CONSECUTIVE_DECLINES": .consecutiveDeclines
            case "ACH_PAYMENT_HISTORY": .achPaymentHistory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "AUTHORIZATION"
        case .authentication: "AUTHENTICATION"
        case .tokenization: "TOKENIZATION"
        case .achReceipt: "ACH_RECEIPT"
        case .cardTransaction: "CARD_TRANSACTION"
        case .achPayment: "ACH_PAYMENT"
        case .externalBankAccount: "EXTERNAL_BANK_ACCOUNT"
        case .card: "CARD"
        case .accountHolder: "ACCOUNT_HOLDER"
        case .ipMetadata: "IP_METADATA"
        case .spendVelocity: "SPEND_VELOCITY"
        case .paymentVelocity: "PAYMENT_VELOCITY"
        case .transactionHistorySignals: "TRANSACTION_HISTORY_SIGNALS"
        case .consecutiveDeclines: "CONSECUTIVE_DECLINES"
        case .achPaymentHistory: "ACH_PAYMENT_HISTORY"
        case .other(let value): value
        }
    }
}

extension Lithic.RuleFeature.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ACCOUNT": .account
            case "PROGRAM": .program
            case "FINANCIAL_ACCOUNT": .financialAccount
            case "GLOBAL": .global
            case "BUSINESS_ACCOUNT": .businessAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .account: "ACCOUNT"
        case .program: "PROGRAM"
        case .financialAccount: "FINANCIAL_ACCOUNT"
        case .global: "GLOBAL"
        case .businessAccount: "BUSINESS_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension Lithic.RuleFeature.Filters {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .velocityLimitFilters(try Lithic.VelocityLimitFilters.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentVelocityFilters(try Lithic.PaymentVelocityFilters.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .velocityLimitFilters(let value): try Lithic.VelocityLimitFilters.coder.json(value)
                case .paymentVelocityFilters(let value): try Lithic.PaymentVelocityFilters.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.RuleFeature {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case authentication
        case tokenization
        case achReceipt
        case cardTransaction
        case achPayment
        case externalBankAccount
        case card
        case accountHolder
        case ipMetadata
        case spendVelocity
        case paymentVelocity
        case transactionHistorySignals
        case consecutiveDeclines
        case achPaymentHistory
        case other(String)
    }
}

extension Lithic.RuleFeature {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case account
        case program
        case financialAccount
        case global
        case businessAccount
        case other(String)
    }
}

extension Lithic.RuleFeature {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case velocityLimitFilters(Lithic.VelocityLimitFilters)
        indirect case paymentVelocityFilters(Lithic.PaymentVelocityFilters)
        case other(JSON)
    }
}
