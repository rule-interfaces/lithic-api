public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct CardProgram: Sendable {
        package let contract: LithicContracts.API
        package let cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func cardProgram(_ cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.CardProgram { .init(contract: contract, cardProgramToken: cardProgramToken) }
}

extension Lithic.Path.V1.CardProgram {
    public func get() async throws(Lithic.Failure) -> Lithic.CardProgram { try await self.contract.v1.cardPrograms.get(cardProgramToken: self.cardProgramToken) }
}
