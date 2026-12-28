public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCredentials: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expirationMonth: String
        public var expirationYear: String
        public var cvv: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(value: String, expirationMonth: String, expirationYear: String, cvv: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.value = value
            self.expirationMonth = expirationMonth
            self.expirationYear = expirationYear
            self.cvv = cvv
            self.expiresAt = expiresAt
        }
    }
}

extension Lithic.PaymentCredentials: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": "hidden",
                "expirationMonth": expirationMonth as Any,
                "expirationYear": expirationYear as Any,
                "cvv": "hidden",
                "expiresAt": expiresAt as Any,
            ],
            displayStyle: .struct
        )
    }
}
