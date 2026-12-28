public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Avs: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var zipcode: String

        public init(address: String, zipcode: String) {
            self.address = address
            self.zipcode = zipcode
        }
    }
}
