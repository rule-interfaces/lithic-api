public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadConstraints: Hashable, Sendable, JSON.Coded {
        public var acceptedMimeTypes: [String]
        public var maxSizeBytes: Int64

        public init(acceptedMimeTypes: [String], maxSizeBytes: Int64) {
            self.acceptedMimeTypes = acceptedMimeTypes
            self.maxSizeBytes = maxSizeBytes
        }
    }
}
