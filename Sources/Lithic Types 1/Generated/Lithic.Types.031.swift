public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectTfaMethodResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitTfaResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}
