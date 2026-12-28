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
    public struct ReportStatsV2: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var state: Lithic.ReportStatsV2.State
        public var actionCounts: [String: Int64]
        public var examples: [Lithic.ReportStatsV2.Examples]

        public init(version: Int64, state: Lithic.ReportStatsV2.State, actionCounts: [String: Int64], examples: [Lithic.ReportStatsV2.Examples]) {
            self.version = version
            self.state = state
            self.actionCounts = actionCounts
            self.examples = examples
        }
    }
}

extension Lithic.ReportStatsV2.State {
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

extension Lithic.ReportStatsV2.Examples.Actions {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Lithic.has(json, ["type"]) { return .resultAuthentication3DsAction(try Lithic.ResultAuthentication3DsAction.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .resultAuthorizationAction(try Lithic.ResultAuthorizationAction.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tokenizationAction(try Lithic.TokenizationAction.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .achAction(try Lithic.AchAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .resultAuthorizationAction(let value): try Lithic.ResultAuthorizationAction.coder.json(value)
                case .resultAuthentication3DsAction(let value): try Lithic.ResultAuthentication3DsAction.coder.json(value)
                case .tokenizationAction(let value): try Lithic.TokenizationAction.coder.json(value)
                case .achAction(let value): try Lithic.AchAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.ReportStatsV2.Examples {
    public enum Actions: Hashable, Sendable, JSON.Coded {
        indirect case resultAuthorizationAction(Lithic.ResultAuthorizationAction)
        indirect case resultAuthentication3DsAction(Lithic.ResultAuthentication3DsAction)
        indirect case tokenizationAction(Lithic.TokenizationAction)
        indirect case achAction(Lithic.AchAction)
        case other(JSON)
    }
}

extension Lithic.ReportStatsV2 {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case shadow
        case inactive
        case other(String)
    }
}

extension Lithic.ReportStatsV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Examples: Hashable, Sendable, JSON.Coded {
        public var eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actions: [Lithic.ReportStatsV2.Examples.Actions]
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actions: [Lithic.ReportStatsV2.Examples.Actions],
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.eventToken = eventToken
            self.timestamp = timestamp
            self.actions = actions
            self.transactionToken = transactionToken
        }
    }
}
