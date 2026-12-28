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
public import Lithic_Types_2

extension LithicContracts2.V1.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stablecoin: Stablecoin.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Payments.Stablecoin.Request.Create) async throws(Lithic.Failure) -> Lithic.PostPaymentResponse
        }
    }
}

extension LithicContracts2.V1.Payments.Stablecoin: HTTP.Interface {}

extension LithicContracts2.V1.Payments.Stablecoin.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payments/stablecoin"
        HTTP.Body.json(LithicContracts2.V1.Payments.Stablecoin.Request.Create.self)
    }
}

extension LithicContracts2.V1.Payments.Stablecoin {
    public enum Request {}
}

extension LithicContracts2.V1.Payments.Stablecoin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: LithicContracts2.V1.Payments.Stablecoin.Request.Create.TypeValue
        public var hold: LithicContracts2.V1.Payments.Stablecoin.Request.Create.Hold?
        public var memo: String?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            amount: Int64,
            blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            hold: LithicContracts2.V1.Payments.Stablecoin.Request.Create.Hold? = nil,
            memo: String? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.amount = amount
            self.blockchainRecipientToken = blockchainRecipientToken
            self.financialAccountToken = financialAccountToken
            self.hold = hold
            self.memo = memo
            self.token = token
            self.type = .payment
        }

        private init(
            amount: Int64,
            blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: LithicContracts2.V1.Payments.Stablecoin.Request.Create.TypeValue,
            hold: LithicContracts2.V1.Payments.Stablecoin.Request.Create.Hold?,
            memo: String?,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.amount = amount
            self.blockchainRecipientToken = blockchainRecipientToken
            self.financialAccountToken = financialAccountToken
            self.type = type
            self.hold = hold
            self.memo = memo
            self.token = token
        }
    }
}

extension LithicContracts2.V1.Payments.Stablecoin.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.Payments.Stablecoin.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hold: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.token = token
        }
    }
}

extension LithicContracts2.V1.Payments.Stablecoin.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payment = "PAYMENT"
    }
}
