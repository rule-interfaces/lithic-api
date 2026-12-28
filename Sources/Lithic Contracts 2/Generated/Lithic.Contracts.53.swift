public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TokenizationDecisioning: TokenizationDecisioning.Interface, Sendable {
        public protocol Interface {
            var secret: LithicContracts2.V1.TokenizationDecisioning.Secret { get }
        }
    }
}

extension LithicContracts2.V1.TokenizationDecisioning: HTTP.Interface {}
