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
    public struct PciCardResponse: Hashable, Sendable, JSON.Coded {
        public var accountToken: String
        public var cardProgramToken: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastFour: String
        public var pinStatus: Lithic.PciCardResponse.PinStatus
        public var spendLimit: Int64
        public var spendLimitDuration: Lithic.PciCardResponse.SpendLimitDuration
        public var state: Lithic.PciCardResponse.State
        public var tags: [String: String]
        public var token: String
        public var type: Lithic.PciCardResponse.TypeValue
        public var authRuleTokens: [String]?
        public var bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var replacementFor: String?
        public var cardholderCurrency: String?
        public var digitalCardArtToken: String?
        public var expMonth: String?
        public var expYear: String?
        public var funding: Lithic.FundingAccount?
        public var hostname: String?
        public var memo: String?
        public var networkProgramToken: String?
        public var pendingCommands: [String]?
        public var productId: String?
        public var substatus: Lithic.PciCardResponse.Substatus?
        public var comment: String?
        public var pan: String?
        public var cvv: String?

        public init(
            accountToken: String,
            cardProgramToken: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastFour: String,
            pinStatus: Lithic.PciCardResponse.PinStatus,
            spendLimit: Int64,
            spendLimitDuration: Lithic.PciCardResponse.SpendLimitDuration,
            state: Lithic.PciCardResponse.State,
            tags: [String: String],
            token: String,
            type: Lithic.PciCardResponse.TypeValue,
            authRuleTokens: [String]? = nil,
            bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            replacementFor: String? = nil,
            cardholderCurrency: String? = nil,
            digitalCardArtToken: String? = nil,
            expMonth: String? = nil,
            expYear: String? = nil,
            funding: Lithic.FundingAccount? = nil,
            hostname: String? = nil,
            memo: String? = nil,
            networkProgramToken: String? = nil,
            pendingCommands: [String]? = nil,
            productId: String? = nil,
            substatus: Lithic.PciCardResponse.Substatus? = nil,
            comment: String? = nil,
            pan: String? = nil,
            cvv: String? = nil
        ) {
            self.accountToken = accountToken
            self.cardProgramToken = cardProgramToken
            self.created = created
            self.lastFour = lastFour
            self.pinStatus = pinStatus
            self.spendLimit = spendLimit
            self.spendLimitDuration = spendLimitDuration
            self.state = state
            self.tags = tags
            self.token = token
            self.type = type
            self.authRuleTokens = authRuleTokens
            self.bulkOrderToken = bulkOrderToken
            self.replacementFor = replacementFor
            self.cardholderCurrency = cardholderCurrency
            self.digitalCardArtToken = digitalCardArtToken
            self.expMonth = expMonth
            self.expYear = expYear
            self.funding = funding
            self.hostname = hostname
            self.memo = memo
            self.networkProgramToken = networkProgramToken
            self.pendingCommands = pendingCommands
            self.productId = productId
            self.substatus = substatus
            self.comment = comment
            self.pan = pan
            self.cvv = cvv
        }
    }
}

extension Lithic.PciCardResponse.PinStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OK": .ok
            case "BLOCKED": .blocked
            case "NOT_SET": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "OK"
        case .blocked: "BLOCKED"
        case .notSet: "NOT_SET"
        case .other(let value): value
        }
    }
}

extension Lithic.PciCardResponse.SpendLimitDuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANNUALLY": .annually
            case "FOREVER": .forever
            case "MONTHLY": .monthly
            case "TRANSACTION": .transaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annually: "ANNUALLY"
        case .forever: "FOREVER"
        case .monthly: "MONTHLY"
        case .transaction: "TRANSACTION"
        case .other(let value): value
        }
    }
}

extension Lithic.PciCardResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLOSED": .closed
            case "OPEN": .open
            case "PAUSED": .paused
            case "PENDING_ACTIVATION": .pendingActivation
            case "PENDING_FULFILLMENT": .pendingFulfillment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "CLOSED"
        case .open: "OPEN"
        case .paused: "PAUSED"
        case .pendingActivation: "PENDING_ACTIVATION"
        case .pendingFulfillment: "PENDING_FULFILLMENT"
        case .other(let value): value
        }
    }
}

extension Lithic.PciCardResponse.Substatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOST": .lost
            case "COMPROMISED": .compromised
            case "DAMAGED": .damaged
            case "END_USER_REQUEST": .endUserRequest
            case "ISSUER_REQUEST": .issuerRequest
            case "NOT_ACTIVE": .notActive
            case "SUSPICIOUS_ACTIVITY": .suspiciousActivity
            case "INTERNAL_REVIEW": .internalReview
            case "EXPIRED": .expired
            case "UNDELIVERABLE": .undeliverable
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lost: "LOST"
        case .compromised: "COMPROMISED"
        case .damaged: "DAMAGED"
        case .endUserRequest: "END_USER_REQUEST"
        case .issuerRequest: "ISSUER_REQUEST"
        case .notActive: "NOT_ACTIVE"
        case .suspiciousActivity: "SUSPICIOUS_ACTIVITY"
        case .internalReview: "INTERNAL_REVIEW"
        case .expired: "EXPIRED"
        case .undeliverable: "UNDELIVERABLE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.PciCardResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MERCHANT_LOCKED": .merchantLocked
            case "PHYSICAL": .physical
            case "SINGLE_USE": .singleUse
            case "VIRTUAL": .virtual
            case "UNLOCKED": .unlocked
            case "DIGITAL_WALLET": .digitalWallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchantLocked: "MERCHANT_LOCKED"
        case .physical: "PHYSICAL"
        case .singleUse: "SINGLE_USE"
        case .virtual: "VIRTUAL"
        case .unlocked: "UNLOCKED"
        case .digitalWallet: "DIGITAL_WALLET"
        case .other(let value): value
        }
    }
}

extension Lithic.PciCardResponse {
    public enum PinStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case blocked
        case notSet
        case other(String)
    }
}

extension Lithic.PciCardResponse {
    public enum SpendLimitDuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annually
        case forever
        case monthly
        case transaction
        case other(String)
    }
}

extension Lithic.PciCardResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case paused
        case pendingActivation
        case pendingFulfillment
        case other(String)
    }
}

extension Lithic.PciCardResponse {
    public enum Substatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lost
        case compromised
        case damaged
        case endUserRequest
        case issuerRequest
        case notActive
        case suspiciousActivity
        case internalReview
        case expired
        case undeliverable
        case other
        case otherValue(String)
    }
}

extension Lithic.PciCardResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchantLocked
        case physical
        case singleUse
        case virtual
        case unlocked
        case digitalWallet
        case other(String)
    }
}

extension Lithic.PciCardResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accountToken": accountToken as Any,
                "cardProgramToken": cardProgramToken as Any,
                "created": created as Any,
                "lastFour": lastFour as Any,
                "pinStatus": pinStatus as Any,
                "spendLimit": spendLimit as Any,
                "spendLimitDuration": spendLimitDuration as Any,
                "state": state as Any,
                "tags": tags as Any,
                "token": token as Any,
                "type": type as Any,
                "authRuleTokens": authRuleTokens as Any,
                "bulkOrderToken": bulkOrderToken as Any,
                "replacementFor": replacementFor as Any,
                "cardholderCurrency": cardholderCurrency as Any,
                "digitalCardArtToken": digitalCardArtToken as Any,
                "expMonth": expMonth as Any,
                "expYear": expYear as Any,
                "funding": funding as Any,
                "hostname": hostname as Any,
                "memo": memo as Any,
                "networkProgramToken": networkProgramToken as Any,
                "pendingCommands": pendingCommands as Any,
                "productId": productId as Any,
                "substatus": substatus as Any,
                "comment": comment as Any,
                "pan": pan.map { _ in "hidden" } as Any,
                "cvv": cvv.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
