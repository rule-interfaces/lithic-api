public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingAccount: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastFour: String
        public var state: Lithic.FundingAccount.State
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: Lithic.FundingAccount.TypeValue
        public var accountName: String?
        public var nickname: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastFour: String,
            state: Lithic.FundingAccount.State,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Lithic.FundingAccount.TypeValue,
            accountName: String? = nil,
            nickname: String? = nil
        ) {
            self.created = created
            self.lastFour = lastFour
            self.state = state
            self.token = token
            self.type = type
            self.accountName = accountName
            self.nickname = nickname
        }
    }
}

extension Lithic.FundingAccount.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETED": .deleted
            case "ENABLED": .enabled
            case "PENDING": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleted: "DELETED"
        case .enabled: "ENABLED"
        case .pending: "PENDING"
        case .other(let value): value
        }
    }
}

extension Lithic.FundingAccount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEPOSITORY_CHECKING": .depositoryChecking
            case "DEPOSITORY_SAVINGS": .depositorySavings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .depositoryChecking: "DEPOSITORY_CHECKING"
        case .depositorySavings: "DEPOSITORY_SAVINGS"
        case .other(let value): value
        }
    }
}

extension Lithic.FundingAccount {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleted
        case enabled
        case pending
        case other(String)
    }
}

extension Lithic.FundingAccount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case depositoryChecking
        case depositorySavings
        case other(String)
    }
}
