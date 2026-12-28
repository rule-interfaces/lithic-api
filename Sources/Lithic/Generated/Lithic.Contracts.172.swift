public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_3
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct NetworkProgram: Sendable {
        package let contract: LithicContracts.API
        package let networkProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func networkProgram(_ networkProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.NetworkProgram { .init(contract: contract, networkProgramToken: networkProgramToken) }
}

extension Lithic.Path.V1.NetworkProgram {
    public func get() async throws(Lithic.Failure) -> Lithic.NetworkProgram { try await self.contract.v1.networkPrograms.get(networkProgramToken: self.networkProgramToken) }
}
