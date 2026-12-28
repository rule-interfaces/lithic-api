public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts2.V1.Simulate.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Receipt: Receipt.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create) async throws(Lithic.Failure) -> Lithic.SimulatePaymentResponse
        }
    }
}

extension LithicContracts2.V1.Simulate.Payments.Receipt: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.Payments.Receipt.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/payments/receipt"
        HTTP.Body.json(LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.Payments.Receipt {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.Payments.Receipt.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var receiptType: LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create.ReceiptType
        public var amount: Int64
        public var memo: String?

        public init(
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            receiptType: LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create.ReceiptType,
            amount: Int64,
            memo: String? = nil
        ) {
            self.financialAccountToken = financialAccountToken
            self.token = token
            self.receiptType = receiptType
            self.amount = amount
            self.memo = memo
        }
    }
}

extension LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create.ReceiptType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECEIPT_CREDIT": .receiptCredit
            case "RECEIPT_DEBIT": .receiptDebit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .receiptCredit: "RECEIPT_CREDIT"
        case .receiptDebit: "RECEIPT_DEBIT"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create {
    public enum ReceiptType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case receiptCredit
        case receiptDebit
        case other(String)
    }
}
