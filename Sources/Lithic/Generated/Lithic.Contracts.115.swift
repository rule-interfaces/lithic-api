public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Account {
    public struct Signals: Sendable {
        package let contract: LithicContracts.API
        package let accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Account {
    public var signals: Lithic.Path.V1.Account.Signals { .init(contract: contract, accountToken: accountToken) }
}

extension Lithic.Path.V1.Account.Signals {
    public func get() async throws(Lithic.Failure) -> Lithic.SignalsResponse { try await self.contract.v1.accounts.signals.get(accountToken: self.accountToken) }
}
