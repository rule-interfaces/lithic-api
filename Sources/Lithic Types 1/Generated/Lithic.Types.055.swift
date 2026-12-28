public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoCollectionConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var autoCollectionEnabled: Bool

        public init(autoCollectionEnabled: Bool) {
            self.autoCollectionEnabled = autoCollectionEnabled
        }
    }
}
