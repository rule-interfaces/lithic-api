public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    public enum CardTransactionUpdateAction: Hashable, Sendable, JSON.Coded {
        indirect case tagAction(Lithic.CardTransactionUpdateAction.TagAction)
        indirect case createCaseAction(Lithic.CardTransactionUpdateAction.CreateCaseAction)
        case other(JSON)
    }
}

extension Lithic.CardTransactionUpdateAction.TagAction.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.CardTransactionUpdateAction.TagAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tag = "TAG"
    }
}

extension Lithic.CardTransactionUpdateAction.CreateCaseAction.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.CardTransactionUpdateAction.CreateCaseAction.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ACCOUNT": .account
            case "PROGRAM": .program
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .account: "ACCOUNT"
        case .program: "PROGRAM"
        case .other(let value): value
        }
    }
}

extension Lithic.CardTransactionUpdateAction.CreateCaseAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createCase = "CREATE_CASE"
    }
}

extension Lithic.CardTransactionUpdateAction.CreateCaseAction {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case account
        case program
        case other(String)
    }
}

extension Lithic.CardTransactionUpdateAction {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("TAG") { return .tagAction(try Lithic.CardTransactionUpdateAction.TagAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CREATE_CASE") { return .createCaseAction(try Lithic.CardTransactionUpdateAction.CreateCaseAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tagAction(let value): try Lithic.CardTransactionUpdateAction.TagAction.coder.json(value)
                case .createCaseAction(let value): try Lithic.CardTransactionUpdateAction.CreateCaseAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.CardTransactionUpdateAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagAction: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.CardTransactionUpdateAction.TagAction.TypeValue
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
            self.type = .tag
        }

        private init(type: Lithic.CardTransactionUpdateAction.TagAction.TypeValue, key: String, value: String) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension Lithic.CardTransactionUpdateAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCaseAction: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.CardTransactionUpdateAction.CreateCaseAction.TypeValue
        public var scope: Lithic.CardTransactionUpdateAction.CreateCaseAction.Scope
        public var queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(scope: Lithic.CardTransactionUpdateAction.CreateCaseAction.Scope, queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.scope = scope
            self.queueToken = queueToken
            self.type = .createCase
        }

        private init(
            type: Lithic.CardTransactionUpdateAction.CreateCaseAction.TypeValue,
            scope: Lithic.CardTransactionUpdateAction.CreateCaseAction.Scope,
            queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.type = type
            self.scope = scope
            self.queueToken = queueToken
        }
    }
}
