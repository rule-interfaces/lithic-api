public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fleet: Hashable, Sendable, JSON.Coded {
        public var fuel: Lithic.FuelData
        public var amountTotals: Lithic.AmountTotals
        public var serviceType: Lithic.Fleet.ServiceType?
        public var odometer: Int64?
        public var vehicleNumber: String?
        public var driverNumber: String?

        public init(
            fuel: Lithic.FuelData,
            amountTotals: Lithic.AmountTotals,
            serviceType: Lithic.Fleet.ServiceType? = nil,
            odometer: Int64? = nil,
            vehicleNumber: String? = nil,
            driverNumber: String? = nil
        ) {
            self.fuel = fuel
            self.amountTotals = amountTotals
            self.serviceType = serviceType
            self.odometer = odometer
            self.vehicleNumber = vehicleNumber
            self.driverNumber = driverNumber
        }
    }
}

extension Lithic.Fleet.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "UNDEFINED": .undefined
            case "SELF_SERVICE": .selfService
            case "FULL_SERVICE": .fullService
            case "NON_FUEL_ONLY": .nonFuelOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .undefined: "UNDEFINED"
        case .selfService: "SELF_SERVICE"
        case .fullService: "FULL_SERVICE"
        case .nonFuelOnly: "NON_FUEL_ONLY"
        case .other(let value): value
        }
    }
}

extension Lithic.Fleet {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case undefined
        case selfService
        case fullService
        case nonFuelOnly
        case other(String)
    }
}
