public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacktestStats: Hashable, Sendable, JSON.Coded {
        public var version: Int64?
        public var approved: Int64?
        public var declined: Int64?
        public var challenged: Int64?
        public var examples: [Lithic.BacktestStats.Examples]?

        public init(version: Int64? = nil, approved: Int64? = nil, declined: Int64? = nil, challenged: Int64? = nil, examples: [Lithic.BacktestStats.Examples]? = nil) {
            self.version = version
            self.approved = approved
            self.declined = declined
            self.challenged = challenged
            self.examples = examples
        }
    }
}

extension Lithic.BacktestStats.Examples.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            case "CHALLENGED": .challenged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .challenged: "CHALLENGED"
        case .other(let value): value
        }
    }
}

extension Lithic.BacktestStats.Examples {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case challenged
        case other(String)
    }
}

extension Lithic.BacktestStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Examples: Hashable, Sendable, JSON.Coded {
        public var eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var decision: Lithic.BacktestStats.Examples.Decision?

        public init(
            eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            decision: Lithic.BacktestStats.Examples.Decision? = nil
        ) {
            self.eventToken = eventToken
            self.transactionToken = transactionToken
            self.timestamp = timestamp
            self.decision = decision
        }
    }
}
