import Coder_Macros
public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MastercardNetworkSpecificData: Hashable, Sendable, JSON.Coded {
        public var transactionTypeIdentifier: String?
        public var ecommerceSecurityLevelIndicator: String?
        public var onBehalfServiceResult: [Lithic.MastercardNetworkSpecificData.OnBehalfServiceResult]?

        public init(
            transactionTypeIdentifier: String? = nil,
            ecommerceSecurityLevelIndicator: String? = nil,
            onBehalfServiceResult: [Lithic.MastercardNetworkSpecificData.OnBehalfServiceResult]? = nil
        ) {
            self.transactionTypeIdentifier = transactionTypeIdentifier
            self.ecommerceSecurityLevelIndicator = ecommerceSecurityLevelIndicator
            self.onBehalfServiceResult = onBehalfServiceResult
        }
    }
}

extension Lithic.MastercardNetworkSpecificData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnBehalfServiceResult: Hashable, Sendable, JSON.Coded {
        public var service: String
        @Named("result_1")
        public var result1: String
        @Named("result_2")
        public var result2: String

        public init(service: String, result1: String, result2: String) {
            self.service = service
            self.result1 = result1
            self.result2 = result2
        }
    }
}
