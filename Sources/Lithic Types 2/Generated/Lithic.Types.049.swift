public import JSON
public import Lithic_Types_1

extension Lithic {
    public enum CaseTransaction: Hashable, Sendable, JSON.Coded {
        indirect case cardCaseTransaction(Lithic.CardCaseTransaction)
        indirect case paymentCaseTransaction(Lithic.PaymentCaseTransaction)
        case other(JSON)
    }
}

extension Lithic.CaseTransaction {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["category"] == .string("CARD TRANSACTION") { return .cardCaseTransaction(try Lithic.CardCaseTransaction.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("PAYMENT TRANSACTION") { return .paymentCaseTransaction(try Lithic.PaymentCaseTransaction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cardCaseTransaction(let value): try Lithic.CardCaseTransaction.coder.json(value)
                case .paymentCaseTransaction(let value): try Lithic.PaymentCaseTransaction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
