public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeTransactionSeries: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.DisputeTransactionSeries.TypeValue
        public var relatedTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var relatedTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(relatedTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relatedTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.relatedTransactionToken = relatedTransactionToken
            self.relatedTransactionEventToken = relatedTransactionEventToken
            self.type = .dispute
        }

        private init(
            type: Lithic.DisputeTransactionSeries.TypeValue,
            relatedTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relatedTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.type = type
            self.relatedTransactionToken = relatedTransactionToken
            self.relatedTransactionEventToken = relatedTransactionEventToken
        }
    }
}

extension Lithic.DisputeTransactionSeries.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.DisputeTransactionSeries {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dispute = "DISPUTE"
    }
}
