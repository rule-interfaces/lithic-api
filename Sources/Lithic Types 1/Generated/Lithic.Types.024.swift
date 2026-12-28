public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendedCredit: Hashable, Sendable, JSON.Coded {
        public var creditExtended: Int64

        public init(creditExtended: Int64) {
            self.creditExtended = creditExtended
        }
    }
}

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoCollectionConfigurationRequest: Hashable, Sendable, JSON.Coded {
        public var autoCollectionEnabled: Bool?

        public init(autoCollectionEnabled: Bool? = nil) {
            self.autoCollectionEnabled = autoCollectionEnabled
        }
    }
}
