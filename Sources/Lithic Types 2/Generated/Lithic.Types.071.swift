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
    public struct Dispute: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var network: Lithic.Dispute.Network
        public var currency: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var merchant: Lithic.Merchant
        public var liabilityAllocation: Lithic.LiabilityAllocation
        public var events: [Lithic.DisputeEvent]
        public var caseId: String?
        public var claimToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var transactionSeries: Lithic.DisputeTransactionSeries?
        public var status: Lithic.Dispute.Status?
        public var disposition: Lithic.Dispute.Disposition?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            network: Lithic.Dispute.Network,
            currency: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchant: Lithic.Merchant,
            liabilityAllocation: Lithic.LiabilityAllocation,
            events: [Lithic.DisputeEvent],
            caseId: String? = nil,
            claimToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            transactionSeries: Lithic.DisputeTransactionSeries? = nil,
            status: Lithic.Dispute.Status? = nil,
            disposition: Lithic.Dispute.Disposition? = nil
        ) {
            self.token = token
            self.cardToken = cardToken
            self.accountToken = accountToken
            self.network = network
            self.currency = currency
            self.created = created
            self.updated = updated
            self.merchant = merchant
            self.liabilityAllocation = liabilityAllocation
            self.events = events
            self.caseId = caseId
            self.claimToken = claimToken
            self.transactionSeries = transactionSeries
            self.status = status
            self.disposition = disposition
        }
    }
}

extension Lithic.Dispute.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISA": .visa
            case "MASTERCARD": .mastercard
            case "AMEX": .amex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visa: "VISA"
        case .mastercard: "MASTERCARD"
        case .amex: "AMEX"
        case .other(let value): value
        }
    }
}

extension Lithic.Dispute.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Lithic.Dispute.Disposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WON": .won
            case "LOST": .lost
            case "PARTIALLY_WON": .partiallyWon
            case "WITHDRAWN": .withdrawn
            case "DENIED": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .won: "WON"
        case .lost: "LOST"
        case .partiallyWon: "PARTIALLY_WON"
        case .withdrawn: "WITHDRAWN"
        case .denied: "DENIED"
        case .other(let value): value
        }
    }
}

extension Lithic.Dispute {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visa
        case mastercard
        case amex
        case other(String)
    }
}

extension Lithic.Dispute {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(String)
    }
}

extension Lithic.Dispute {
    public enum Disposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case won
        case lost
        case partiallyWon
        case withdrawn
        case denied
        case other(String)
    }
}
