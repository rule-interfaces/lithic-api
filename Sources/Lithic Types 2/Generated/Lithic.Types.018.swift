public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnhancedDataListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.EnhancedData]

        public init(data: [Lithic.EnhancedData]) {
            self.data = data
        }
    }
}
