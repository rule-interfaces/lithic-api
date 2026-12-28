public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultAuthentication3DsAction: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.ResultAuthentication3DsAction.TypeValue

        public init(type: Lithic.ResultAuthentication3DsAction.TypeValue) {
            self.type = type
        }
    }
}

extension Lithic.ResultAuthentication3DsAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECLINE": .decline
            case "CHALLENGE": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decline: "DECLINE"
        case .challenge: "CHALLENGE"
        case .other(let value): value
        }
    }
}

extension Lithic.ResultAuthentication3DsAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decline
        case challenge
        case other(String)
    }
}
