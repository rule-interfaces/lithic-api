public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1.AccountHolder {
    public struct Entities: Sendable {
        package let contract: LithicContracts.API
        package let accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.AccountHolder {
    public var entities: Lithic.Path.V1.AccountHolder.Entities { .init(contract: contract, accountHolderToken: accountHolderToken) }
}

extension Lithic.Path.V1.AccountHolder.Entities {
    public func create(
        address: Lithic.EntityAddress,
        dob: String,
        email: String,
        firstName: String,
        lastName: String,
        phoneNumber: String,
        governmentId: String,
        type: LithicContracts1.V1.AccountHolders.Entities.Request.Create.TypeValue
    ) async throws(Lithic.Failure) -> Lithic.CreateEntityResponse {
        try await self.contract.v1.accountHolders.entities.create(
            accountHolderToken: self.accountHolderToken,
            LithicContracts1.V1.AccountHolders.Entities.Request.Create(
                address: address,
                dob: dob,
                email: email,
                firstName: firstName,
                lastName: lastName,
                phoneNumber: phoneNumber,
                governmentId: governmentId,
                type: type
            )
        )
    }
}
