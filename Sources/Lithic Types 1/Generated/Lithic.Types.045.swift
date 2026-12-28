public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleWebPushProvisioningResponse: Hashable, Sendable, JSON.Coded {
        public var googleOpc: String?
        public var tspOpc: String?

        public init(googleOpc: String? = nil, tspOpc: String? = nil) {
            self.googleOpc = googleOpc
            self.tspOpc = tspOpc
        }
    }
}
