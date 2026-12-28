public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Carrier: Hashable, Sendable, JSON.Coded {
        public var qrCodeUrl: String?

        public init(qrCodeUrl: String? = nil) {
            self.qrCodeUrl = qrCodeUrl
        }
    }
}
