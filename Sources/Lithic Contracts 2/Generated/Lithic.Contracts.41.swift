public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            var authorizationAdvice: LithicContracts2.V1.Simulate.AuthorizationAdvice { get }
            var authorize: LithicContracts2.V1.Simulate.Authorize { get }
            var clearing: LithicContracts2.V1.Simulate.Clearing { get }
            var creditAuthorizationAdvice: LithicContracts2.V1.Simulate.CreditAuthorizationAdvice { get }
            var eventSubscriptions: LithicContracts2.V1.Simulate.EventSubscriptions { get }
            var payments: LithicContracts2.V1.Simulate.Payments { get }
            var `return`: LithicContracts2.V1.Simulate.Return { get }
            var returnReversal: LithicContracts2.V1.Simulate.ReturnReversal { get }
            var tokenizations: LithicContracts2.V1.Simulate.Tokenizations { get }
            var void: LithicContracts2.V1.Simulate.Void { get }
            var accountHolders: LithicContracts2.V1.Simulate.AccountHolders { get }
        }
    }
}

extension LithicContracts2.V1.Simulate: HTTP.Interface {}
