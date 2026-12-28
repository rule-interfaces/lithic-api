public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TfaMethod: Hashable, Sendable, JSON.Coded {
        public var method: Lithic.TfaMethod.Method
        public var destination: String

        public init(method: Lithic.TfaMethod.Method, destination: String) {
            self.method = method
            self.destination = destination
        }
    }
}

extension Lithic.TfaMethod.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SMS": .sms
            case "EMAIL": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "SMS"
        case .email: "EMAIL"
        case .other(let value): value
        }
    }
}

extension Lithic.TfaMethod {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case email
        case other(String)
    }
}
