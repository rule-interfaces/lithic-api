public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    public enum AchPaymentUpdateAction: Hashable, Sendable, JSON.Coded {
        indirect case tagAction(Lithic.AchPaymentUpdateAction.TagAction)
        indirect case createCaseAction(Lithic.AchPaymentUpdateAction.CreateCaseAction)
        case other(JSON)
    }
}

extension Lithic.AchPaymentUpdateAction.TagAction.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.AchPaymentUpdateAction.TagAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tag = "TAG"
    }
}

extension Lithic.AchPaymentUpdateAction.CreateCaseAction.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.AchPaymentUpdateAction.CreateCaseAction.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FINANCIAL_ACCOUNT": .financialAccount
            case "PROGRAM": .program
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .financialAccount: "FINANCIAL_ACCOUNT"
        case .program: "PROGRAM"
        case .other(let value): value
        }
    }
}

extension Lithic.AchPaymentUpdateAction.CreateCaseAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createCase = "CREATE_CASE"
    }
}

extension Lithic.AchPaymentUpdateAction.CreateCaseAction {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case financialAccount
        case program
        case other(String)
    }
}

extension Lithic.AchPaymentUpdateAction {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("TAG") { return .tagAction(try Lithic.AchPaymentUpdateAction.TagAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CREATE_CASE") { return .createCaseAction(try Lithic.AchPaymentUpdateAction.CreateCaseAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tagAction(let value): try Lithic.AchPaymentUpdateAction.TagAction.coder.json(value)
                case .createCaseAction(let value): try Lithic.AchPaymentUpdateAction.CreateCaseAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.AchPaymentUpdateAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagAction: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.AchPaymentUpdateAction.TagAction.TypeValue
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
            self.type = .tag
        }

        private init(type: Lithic.AchPaymentUpdateAction.TagAction.TypeValue, key: String, value: String) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension Lithic.AchPaymentUpdateAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCaseAction: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.AchPaymentUpdateAction.CreateCaseAction.TypeValue
        public var scope: Lithic.AchPaymentUpdateAction.CreateCaseAction.Scope
        public var queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(scope: Lithic.AchPaymentUpdateAction.CreateCaseAction.Scope, queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.scope = scope
            self.queueToken = queueToken
            self.type = .createCase
        }

        private init(type: Lithic.AchPaymentUpdateAction.CreateCaseAction.TypeValue, scope: Lithic.AchPaymentUpdateAction.CreateCaseAction.Scope, queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.type = type
            self.scope = scope
            self.queueToken = queueToken
        }
    }
}
