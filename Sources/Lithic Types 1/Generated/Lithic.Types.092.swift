public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkInfo: Hashable, Sendable, JSON.Coded {
        public var acquirer: Lithic.NetworkInfo.Acquirer?
        public var amex: Lithic.NetworkInfo.Amex?
        public var mastercard: Lithic.NetworkInfo.Mastercard?
        public var visa: Lithic.NetworkInfo.Visa?

        public init(acquirer: Lithic.NetworkInfo.Acquirer? = nil, amex: Lithic.NetworkInfo.Amex? = nil, mastercard: Lithic.NetworkInfo.Mastercard? = nil, visa: Lithic.NetworkInfo.Visa? = nil) {
            self.acquirer = acquirer
            self.amex = amex
            self.mastercard = mastercard
            self.visa = visa
        }
    }
}

extension Lithic.NetworkInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Acquirer: Hashable, Sendable, JSON.Coded {
        public var acquirerReferenceNumber: String?
        public var retrievalReferenceNumber: String?

        public init(acquirerReferenceNumber: String? = nil, retrievalReferenceNumber: String? = nil) {
            self.acquirerReferenceNumber = acquirerReferenceNumber
            self.retrievalReferenceNumber = retrievalReferenceNumber
        }
    }
}

extension Lithic.NetworkInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amex: Hashable, Sendable, JSON.Coded {
        public var transactionId: String?
        public var originalTransactionId: String?

        public init(transactionId: String? = nil, originalTransactionId: String? = nil) {
            self.transactionId = transactionId
            self.originalTransactionId = originalTransactionId
        }
    }
}

extension Lithic.NetworkInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mastercard: Hashable, Sendable, JSON.Coded {
        public var banknetReferenceNumber: String?
        public var switchSerialNumber: String?
        public var originalBanknetReferenceNumber: String?
        public var originalSwitchSerialNumber: String?

        public init(banknetReferenceNumber: String? = nil, switchSerialNumber: String? = nil, originalBanknetReferenceNumber: String? = nil, originalSwitchSerialNumber: String? = nil) {
            self.banknetReferenceNumber = banknetReferenceNumber
            self.switchSerialNumber = switchSerialNumber
            self.originalBanknetReferenceNumber = originalBanknetReferenceNumber
            self.originalSwitchSerialNumber = originalSwitchSerialNumber
        }
    }
}

extension Lithic.NetworkInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visa: Hashable, Sendable, JSON.Coded {
        public var transactionId: String?
        public var originalTransactionId: String?

        public init(transactionId: String? = nil, originalTransactionId: String? = nil) {
            self.transactionId = transactionId
            self.originalTransactionId = originalTransactionId
        }
    }
}
