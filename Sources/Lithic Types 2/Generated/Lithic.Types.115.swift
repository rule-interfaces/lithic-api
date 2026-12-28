public import JSON
public import Lithic_Types_1

extension Lithic {
    public enum DisputeEvent: Hashable, Sendable, JSON.Coded {
        indirect case workflowEvent(Lithic.WorkflowEvent)
        indirect case disputeFinancialEvent(Lithic.DisputeFinancialEvent)
        indirect case cardholderLiabilityEvent(Lithic.CardholderLiabilityEvent)
        case other(JSON)
    }
}

extension Lithic.DisputeEvent {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("WORKFLOW") { return .workflowEvent(try Lithic.WorkflowEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("FINANCIAL") { return .disputeFinancialEvent(try Lithic.DisputeFinancialEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CARDHOLDER_LIABILITY") { return .cardholderLiabilityEvent(try Lithic.CardholderLiabilityEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowEvent(let value): try Lithic.WorkflowEvent.coder.json(value)
                case .disputeFinancialEvent(let value): try Lithic.DisputeFinancialEvent.coder.json(value)
                case .cardholderLiabilityEvent(let value): try Lithic.CardholderLiabilityEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
