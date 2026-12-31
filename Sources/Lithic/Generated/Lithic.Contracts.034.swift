public import Coder
public import IETF_RFC_9562
public import Lithic_Types

extension Lithic.Path.V1.Transactions {
    public struct Event: Sendable {
        package let contract: LithicContracts.API
        package let eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Transactions {
    public func event(_ eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Transactions.Event { .init(contract: contract, eventToken: eventToken) }
}
