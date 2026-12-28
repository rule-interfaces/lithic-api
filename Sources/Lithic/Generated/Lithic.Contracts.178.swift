public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V2 {
    public struct Disputes: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V2 {
    public var disputes: Lithic.Path.V2.Disputes { .init(contract: contract) }
}

extension Lithic.Path.V2.Disputes {
    public func list(
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil,
        endingBefore: String? = nil,
        disputedTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        claimToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> Lithic.DisputesResponse {
        try await self.contract.v2.disputes.list(
            LithicContracts.API.V2.Disputes.Request.ListQuery(
                begin: begin,
                end: end,
                pageSize: pageSize,
                startingAfter: startingAfter,
                endingBefore: endingBefore,
                disputedTransactionToken: disputedTransactionToken,
                claimToken: claimToken,
                cardToken: cardToken,
                accountToken: accountToken
            )
        )
    }
}
