public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlockchainRecipient: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var chain: String
        public var owner: String
        public var ownerType: Lithic.BlockchainRecipient.OwnerType
        public var programId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: Lithic.BlockchainRecipient.State
        public var verificationState: Lithic.BlockchainRecipient.VerificationState
        public var addressTag: String?
        public var externalId: String?
        public var name: String?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            chain: String,
            owner: String,
            ownerType: Lithic.BlockchainRecipient.OwnerType,
            programId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Lithic.BlockchainRecipient.State,
            verificationState: Lithic.BlockchainRecipient.VerificationState,
            addressTag: String? = nil,
            externalId: String? = nil,
            name: String? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.token = token
            self.chain = chain
            self.owner = owner
            self.ownerType = ownerType
            self.programId = programId
            self.created = created
            self.updated = updated
            self.state = state
            self.verificationState = verificationState
            self.addressTag = addressTag
            self.externalId = externalId
            self.name = name
            self.accountToken = accountToken
        }
    }
}

extension Lithic.BlockchainRecipient.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDIVIDUAL": .individual
            case "BUSINESS": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "INDIVIDUAL"
        case .business: "BUSINESS"
        case .other(let value): value
        }
    }
}

extension Lithic.BlockchainRecipient.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "CLOSED": .closed
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .closed: "CLOSED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Lithic.BlockchainRecipient.VerificationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "ENABLED": .enabled
            case "FAILED_VERIFICATION": .failedVerification
            case "INSUFFICIENT_FUNDS": .insufficientFunds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .enabled: "ENABLED"
        case .failedVerification: "FAILED_VERIFICATION"
        case .insufficientFunds: "INSUFFICIENT_FUNDS"
        case .other(let value): value
        }
    }
}

extension Lithic.BlockchainRecipient {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}

extension Lithic.BlockchainRecipient {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case closed
        case paused
        case other(String)
    }
}

extension Lithic.BlockchainRecipient {
    public enum VerificationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case enabled
        case failedVerification
        case insufficientFunds
        case other(String)
    }
}
