public import Coder
public import IETF_RFC_3339
public import Lithic_Contracts_3
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct NetworkPrograms: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var networkPrograms: Lithic.Path.V1.NetworkPrograms { .init(contract: contract) }
}

extension Lithic.Path.V1.NetworkPrograms {
    public func list(
        pageSize: Int64? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Lithic.Failure) -> LithicContracts3.V1.NetworkPrograms.Reply.List {
        try await self.contract.v1.networkPrograms.list(LithicContracts3.V1.NetworkPrograms.Request.ListQuery(pageSize: pageSize, begin: begin, end: end))
    }
}
