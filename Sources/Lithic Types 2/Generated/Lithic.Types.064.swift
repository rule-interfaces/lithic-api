public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRuleVersion: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var state: Lithic.AuthRuleVersion.State
        public var parameters: Lithic.AuthRuleParameters
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(version: Int64, state: Lithic.AuthRuleVersion.State, parameters: Lithic.AuthRuleParameters, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.version = version
            self.state = state
            self.parameters = parameters
            self.created = created
        }
    }
}

extension Lithic.AuthRuleVersion.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "SHADOW": .shadow
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .shadow: "SHADOW"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleVersion {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case shadow
        case inactive
        case other(String)
    }
}
