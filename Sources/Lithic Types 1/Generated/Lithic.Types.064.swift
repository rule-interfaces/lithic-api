public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StablecoinMethodAttributes: Hashable, Sendable, JSON.Coded {
        public var chain: String
        public var transactionHash: String?

        public init(chain: String, transactionHash: String? = nil) {
            self.chain = chain
            self.transactionHash = transactionHash
        }
    }
}
