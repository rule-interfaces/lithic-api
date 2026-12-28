public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowEventData: Hashable, Sendable, JSON.Coded {
        public let stage: Lithic.WorkflowEventData.Stage
        public var action: Lithic.WorkflowEventData.Action
        public var reason: String?
        public var amount: Int64?
        public var disposition: Lithic.WorkflowEventData.Disposition?

        public init(action: Lithic.WorkflowEventData.Action, reason: String? = nil, amount: Int64? = nil, disposition: Lithic.WorkflowEventData.Disposition? = nil) {
            self.action = action
            self.reason = reason
            self.amount = amount
            self.disposition = disposition
            self.stage = .claim
        }

        private init(stage: Lithic.WorkflowEventData.Stage, action: Lithic.WorkflowEventData.Action, reason: String?, amount: Int64?, disposition: Lithic.WorkflowEventData.Disposition?) {
            self.stage = stage
            self.action = action
            self.reason = reason
            self.amount = amount
            self.disposition = disposition
        }
    }
}

extension Lithic.WorkflowEventData.Stage {
    public var description: String { rawValue }
}

extension Lithic.WorkflowEventData.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPENED": .opened
            case "CLOSED": .closed
            case "REOPENED": .reopened
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opened: "OPENED"
        case .closed: "CLOSED"
        case .reopened: "REOPENED"
        case .other(let value): value
        }
    }
}

extension Lithic.WorkflowEventData.Disposition {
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

extension Lithic.WorkflowEventData {
    public enum Stage: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case claim = "CLAIM"
    }
}

extension Lithic.WorkflowEventData {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opened
        case closed
        case reopened
        case other(String)
    }
}

extension Lithic.WorkflowEventData {
    public enum Disposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case won
        case lost
        case partiallyWon
        case withdrawn
        case denied
        case other(String)
    }
}
