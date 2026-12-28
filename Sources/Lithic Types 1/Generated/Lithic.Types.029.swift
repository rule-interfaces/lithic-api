public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulatePaymentResponse: Hashable, Sendable, JSON.Coded {
        public var result: Lithic.SimulatePaymentResponse.Result
        public var transactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var debuggingRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(result: Lithic.SimulatePaymentResponse.Result, transactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, debuggingRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.result = result
            self.transactionEventToken = transactionEventToken
            self.debuggingRequestId = debuggingRequestId
        }
    }
}

extension Lithic.SimulatePaymentResponse.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Lithic.SimulatePaymentResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}
