public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct AccountHolders: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var accountHolders: Lithic.Path.V1.AccountHolders { .init(contract: contract) }
}

extension Lithic.Path.V1.AccountHolders {
    public func list(
        externalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        limit: Int64? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        legalBusinessName: String? = nil,
        phoneNumber: String? = nil,
        email: String? = nil,
        endingBefore: String? = nil,
        startingAfter: String? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.AccountHolders.Reply.List {
        try await self.contract.v1.accountHolders.list(
            LithicContracts1.V1.AccountHolders.Request.ListQuery(
                externalId: externalId,
                limit: limit,
                firstName: firstName,
                lastName: lastName,
                legalBusinessName: legalBusinessName,
                phoneNumber: phoneNumber,
                email: email,
                endingBefore: endingBefore,
                startingAfter: startingAfter,
                begin: begin,
                end: end
            )
        )
    }

    public func create(_ request: LithicContracts1.V1.AccountHolders.Request.CreateBody) async throws(Lithic.Failure) -> LithicContracts1.V1.AccountHolders.Reply.Create {
        try await self.contract.v1.accountHolders.create(request)
    }
}
