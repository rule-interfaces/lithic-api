public import JSON
public import Lithic_Types_1

extension Lithic {
    public enum BaseTransactionResponse: Hashable, Sendable, JSON.Coded {
        indirect case financialTransaction(Lithic.FinancialTransaction)
        indirect case bookTransferTransaction(Lithic.BookTransferTransaction)
        indirect case baseCardTransaction(Lithic.BaseCardTransaction)
        indirect case paymentTransaction(Lithic.PaymentTransaction)
        indirect case externalPaymentResponse(Lithic.ExternalPaymentResponse)
        indirect case managementOperationTransaction(Lithic.ManagementOperationTransaction)
        indirect case holdTransaction(Lithic.HoldTransaction)
        case other(JSON)
    }
}

extension Lithic.BaseTransactionResponse {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["family"] == .string("PAYMENT") { return .paymentTransaction(try Lithic.PaymentTransaction.coder.parse(json: json)) }
                if json.isObject && json["family"] == .string("CARD") { return .baseCardTransaction(try Lithic.BaseCardTransaction.coder.parse(json: json)) }
                if json.isObject && json["family"] == .string("INTERNAL") { return .financialTransaction(try Lithic.FinancialTransaction.coder.parse(json: json)) }
                if json.isObject && json["family"] == .string("TRANSFER") { return .bookTransferTransaction(try Lithic.BookTransferTransaction.coder.parse(json: json)) }
                if json.isObject && json["family"] == .string("EXTERNAL_PAYMENT") { return .externalPaymentResponse(try Lithic.ExternalPaymentResponse.coder.parse(json: json)) }
                if json.isObject && json["family"] == .string("MANAGEMENT_OPERATION") { return .managementOperationTransaction(try Lithic.ManagementOperationTransaction.coder.parse(json: json)) }
                if json.isObject && json["family"] == .string("HOLD") { return .holdTransaction(try Lithic.HoldTransaction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .financialTransaction(let value): try Lithic.FinancialTransaction.coder.json(value)
                case .bookTransferTransaction(let value): try Lithic.BookTransferTransaction.coder.json(value)
                case .baseCardTransaction(let value): try Lithic.BaseCardTransaction.coder.json(value)
                case .paymentTransaction(let value): try Lithic.PaymentTransaction.coder.json(value)
                case .externalPaymentResponse(let value): try Lithic.ExternalPaymentResponse.coder.json(value)
                case .managementOperationTransaction(let value): try Lithic.ManagementOperationTransaction.coder.json(value)
                case .holdTransaction(let value): try Lithic.HoldTransaction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
