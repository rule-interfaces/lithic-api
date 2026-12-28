public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FuelData: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.FuelData.TypeValue?
        public var quantity: String?
        public var unitPrice: Int64?
        public var unitOfMeasure: Lithic.FuelData.UnitOfMeasure?

        public init(type: Lithic.FuelData.TypeValue? = nil, quantity: String? = nil, unitPrice: Int64? = nil, unitOfMeasure: Lithic.FuelData.UnitOfMeasure? = nil) {
            self.type = type
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension Lithic.FuelData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "REGULAR": .regular
            case "MID_PLUS": .midPlus
            case "PREMIUM_SUPER": .premiumSuper
            case "MID_PLUS_2": .midPlus2
            case "PREMIUM_SUPER_2": .premiumSuper2
            case "ETHANOL_5_7_BLEND": .ethanol57Blend
            case "MID_PLUS_ETHANOL_5_7_PERCENT_BLEND": .midPlusEthanol57PercentBlend
            case "PREMIUM_SUPER_ETHANOL_5_7_PERCENT_BLEND": .premiumSuperEthanol57PercentBlend
            case "ETHANOL_7_7_PERCENT_BLEND": .ethanol77PercentBlend
            case "MID_PLUS_ETHANOL_7_7_PERCENT_BLEND": .midPlusEthanol77PercentBlend
            case "GREEN_GASOLINE_REGULAR": .greenGasolineRegular
            case "GREEN_GASOLINE_MID_PLUS": .greenGasolineMidPlus
            case "GREEN_GASOLINE_PREMIUM_SUPER": .greenGasolinePremiumSuper
            case "REGULAR_DIESEL_2": .regularDiesel2
            case "PREMIUM_DIESEL_2": .premiumDiesel2
            case "REGULAR_DIESEL_1": .regularDiesel1
            case "COMPRESSED_NATURAL_GAS": .compressedNaturalGas
            case "LIQUID_PROPANE_GAS": .liquidPropaneGas
            case "LIQUID_NATURAL_GAS": .liquidNaturalGas
            case "E_85": .e85
            case "REFORMULATED_1": .reformulated1
            case "REFORMULATED_2": .reformulated2
            case "REFORMULATED_3": .reformulated3
            case "REFORMULATED_4": .reformulated4
            case "REFORMULATED_5": .reformulated5
            case "DIESEL_OFF_ROAD_1_AND_2_NON_TAXABLE": .dieselOffRoad1And2NonTaxable
            case "DIESEL_OFF_ROAD_NON_TAXABLE": .dieselOffRoadNonTaxable
            case "BIODIESEL_BLEND_OFF_ROAD_NON_TAXABLE": .biodieselBlendOffRoadNonTaxable
            case "UNDEFINED_FUEL": .undefinedFuel
            case "RACING_FUEL": .racingFuel
            case "MID_PLUS_2_10_PERCENT_BLEND": .midPlus210PercentBlend
            case "PREMIUM_SUPER_2_10_PERCENT_BLEND": .premiumSuper210PercentBlend
            case "MID_PLUS_ETHANOL_2_15_PERCENT_BLEND": .midPlusEthanol215PercentBlend
            case "PREMIUM_SUPER_ETHANOL_2_15_PERCENT_BLEND": .premiumSuperEthanol215PercentBlend
            case "PREMIUM_SUPER_ETHANOL_7_7_PERCENT_BLEND": .premiumSuperEthanol77PercentBlend
            case "REGULAR_ETHANOL_10_PERCENT_BLEND": .regularEthanol10PercentBlend
            case "MID_PLUS_ETHANOL_10_PERCENT_BLEND": .midPlusEthanol10PercentBlend
            case "PREMIUM_SUPER_ETHANOL_10_PERCENT_BLEND": .premiumSuperEthanol10PercentBlend
            case "B2_DIESEL_BLEND_2_PERCENT_BIODIESEL": .b2DieselBlend2PercentBiodiesel
            case "B5_DIESEL_BLEND_5_PERCENT_BIODIESEL": .b5DieselBlend5PercentBiodiesel
            case "B10_DIESEL_BLEND_10_PERCENT_BIODIESEL": .b10DieselBlend10PercentBiodiesel
            case "B11_DIESEL_BLEND_11_PERCENT_BIODIESEL": .b11DieselBlend11PercentBiodiesel
            case "B15_DIESEL_BLEND_15_PERCENT_BIODIESEL": .b15DieselBlend15PercentBiodiesel
            case "B20_DIESEL_BLEND_20_PERCENT_BIODIESEL": .b20DieselBlend20PercentBiodiesel
            case "B100_DIESEL_BLEND_100_PERCENT_BIODIESEL": .b100DieselBlend100PercentBiodiesel
            case "B1_DIESEL_BLEND_1_PERCENT_BIODIESEL": .b1DieselBlend1PercentBiodiesel
            case "ADDITIZED_DIESEL_2": .additizedDiesel2
            case "ADDITIZED_DIESEL_3": .additizedDiesel3
            case "RENEWABLE_DIESEL_R95": .renewableDieselR95
            case "RENEWABLE_DIESEL_BIODIESEL_6_20_PERCENT": .renewableDieselBiodiesel620Percent
            case "DIESEL_EXHAUST_FLUID": .dieselExhaustFluid
            case "PREMIUM_DIESEL_1": .premiumDiesel1
            case "REGULAR_ETHANOL_15_PERCENT_BLEND": .regularEthanol15PercentBlend
            case "MID_PLUS_ETHANOL_15_PERCENT_BLEND": .midPlusEthanol15PercentBlend
            case "PREMIUM_SUPER_ETHANOL_15_PERCENT_BLEND": .premiumSuperEthanol15PercentBlend
            case "PREMIUM_DIESEL_BLEND_LESS_THAN_20_PERCENT_BIODIESEL": .premiumDieselBlendLessThan20PercentBiodiesel
            case "PREMIUM_DIESEL_BLEND_GREATER_THAN_20_PERCENT_BIODIESEL": .premiumDieselBlendGreaterThan20PercentBiodiesel
            case "B75_DIESEL_BLEND_75_PERCENT_BIODIESEL": .b75DieselBlend75PercentBiodiesel
            case "B99_DIESEL_BLEND_99_PERCENT_BIODIESEL": .b99DieselBlend99PercentBiodiesel
            case "MISCELLANEOUS_FUEL": .miscellaneousFuel
            case "JET_FUEL": .jetFuel
            case "AVIATION_FUEL_REGULAR": .aviationFuelRegular
            case "AVIATION_FUEL_PREMIUM": .aviationFuelPremium
            case "AVIATION_FUEL_JP8": .aviationFuelJp8
            case "AVIATION_FUEL_4": .aviationFuel4
            case "AVIATION_FUEL_5": .aviationFuel5
            case "BIOJET_DIESEL": .biojetDiesel
            case "AVIATION_BIOFUEL_GASOLINE": .aviationBiofuelGasoline
            case "MISCELLANEOUS_AVIATION_FUEL": .miscellaneousAviationFuel
            case "MARINE_FUEL_1": .marineFuel1
            case "MARINE_FUEL_2": .marineFuel2
            case "MARINE_FUEL_3": .marineFuel3
            case "MARINE_FUEL_4": .marineFuel4
            case "MARINE_FUEL_5": .marineFuel5
            case "MARINE_OTHER": .marineOther
            case "MARINE_DIESEL": .marineDiesel
            case "MISCELLANEOUS_MARINE_FUEL": .miscellaneousMarineFuel
            case "KEROSENE_LOW_SULFUR": .keroseneLowSulfur
            case "WHITE_GAS": .whiteGas
            case "HEATING_OIL": .heatingOil
            case "OTHER_FUEL_NON_TAXABLE": .otherFuelNonTaxable
            case "KEROSENE_ULTRA_LOW_SULFUR": .keroseneUltraLowSulfur
            case "KEROSENE_LOW_SULFUR_NON_TAXABLE": .keroseneLowSulfurNonTaxable
            case "KEROSENE_ULTRA_LOW_SULFUR_NON_TAXABLE": .keroseneUltraLowSulfurNonTaxable
            case "EVC_1_LEVEL_1_CHARGE_110V_15_AMP": .evc1Level1Charge110V15Amp
            case "EVC_2_LEVEL_2_CHARGE_240V_15_40_AMP": .evc2Level2Charge240V1540Amp
            case "EVC_3_LEVEL_3_CHARGE_480V_3_PHASE_CHARGE": .evc3Level3Charge480V3PhaseCharge
            case "BIODIESEL_BLEND_2_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend2PercentOffRoadNonTaxable
            case "BIODIESEL_BLEND_5_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend5PercentOffRoadNonTaxable
            case "BIODIESEL_BLEND_10_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend10PercentOffRoadNonTaxable
            case "BIODIESEL_BLEND_11_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend11PercentOffRoadNonTaxable
            case "BIODIESEL_BLEND_15_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend15PercentOffRoadNonTaxable
            case "BIODIESEL_BLEND_20_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend20PercentOffRoadNonTaxable
            case "DIESEL_1_OFF_ROAD_NON_TAXABLE": .diesel1OffRoadNonTaxable
            case "DIESEL_2_OFF_ROAD_NON_TAXABLE": .diesel2OffRoadNonTaxable
            case "DIESEL_1_PREMIUM_OFF_ROAD_NON_TAXABLE": .diesel1PremiumOffRoadNonTaxable
            case "DIESEL_2_PREMIUM_OFF_ROAD_NON_TAXABLE": .diesel2PremiumOffRoadNonTaxable
            case "ADDITIVE_DOSAGE": .additiveDosage
            case "ETHANOL_BLENDS_E16_E84": .ethanolBlendsE16E84
            case "LOW_OCTANE_UNL": .lowOctaneUnl
            case "BLENDED_DIESEL_1_AND_2": .blendedDiesel1And2
            case "OFF_ROAD_REGULAR_NON_TAXABLE": .offRoadRegularNonTaxable
            case "OFF_ROAD_MID_PLUS_NON_TAXABLE": .offRoadMidPlusNonTaxable
            case "OFF_ROAD_PREMIUM_SUPER_NON_TAXABLE": .offRoadPremiumSuperNonTaxable
            case "OFF_ROAD_MID_PLUS_2_NON_TAXABLE": .offRoadMidPlus2NonTaxable
            case "OFF_ROAD_PREMIUM_SUPER_2_NON_TAXABLE": .offRoadPremiumSuper2NonTaxable
            case "RECREATIONAL_FUEL_90_OCTANE": .recreationalFuel90Octane
            case "HYDROGEN_H35": .hydrogenH35
            case "HYDROGEN_H70": .hydrogenH70
            case "RENEWABLE_DIESEL_R95_OFF_ROAD_NON_TAXABLE": .renewableDieselR95OffRoadNonTaxable
            case "BIODIESEL_BLEND_1_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend1PercentOffRoadNonTaxable
            case "BIODIESEL_BLEND_75_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend75PercentOffRoadNonTaxable
            case "BIODIESEL_BLEND_99_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend99PercentOffRoadNonTaxable
            case "BIODIESEL_BLEND_100_PERCENT_OFF_ROAD_NON_TAXABLE": .biodieselBlend100PercentOffRoadNonTaxable
            case "RENEWABLE_DIESEL_BIODIESEL_6_20_PERCENT_OFF_ROAD_NON_TAXABLE": .renewableDieselBiodiesel620PercentOffRoadNonTaxable
            case "MISCELLANEOUS_OTHER_FUEL": .miscellaneousOtherFuel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .regular: "REGULAR"
        case .midPlus: "MID_PLUS"
        case .premiumSuper: "PREMIUM_SUPER"
        case .midPlus2: "MID_PLUS_2"
        case .premiumSuper2: "PREMIUM_SUPER_2"
        case .ethanol57Blend: "ETHANOL_5_7_BLEND"
        case .midPlusEthanol57PercentBlend: "MID_PLUS_ETHANOL_5_7_PERCENT_BLEND"
        case .premiumSuperEthanol57PercentBlend: "PREMIUM_SUPER_ETHANOL_5_7_PERCENT_BLEND"
        case .ethanol77PercentBlend: "ETHANOL_7_7_PERCENT_BLEND"
        case .midPlusEthanol77PercentBlend: "MID_PLUS_ETHANOL_7_7_PERCENT_BLEND"
        case .greenGasolineRegular: "GREEN_GASOLINE_REGULAR"
        case .greenGasolineMidPlus: "GREEN_GASOLINE_MID_PLUS"
        case .greenGasolinePremiumSuper: "GREEN_GASOLINE_PREMIUM_SUPER"
        case .regularDiesel2: "REGULAR_DIESEL_2"
        case .premiumDiesel2: "PREMIUM_DIESEL_2"
        case .regularDiesel1: "REGULAR_DIESEL_1"
        case .compressedNaturalGas: "COMPRESSED_NATURAL_GAS"
        case .liquidPropaneGas: "LIQUID_PROPANE_GAS"
        case .liquidNaturalGas: "LIQUID_NATURAL_GAS"
        case .e85: "E_85"
        case .reformulated1: "REFORMULATED_1"
        case .reformulated2: "REFORMULATED_2"
        case .reformulated3: "REFORMULATED_3"
        case .reformulated4: "REFORMULATED_4"
        case .reformulated5: "REFORMULATED_5"
        case .dieselOffRoad1And2NonTaxable: "DIESEL_OFF_ROAD_1_AND_2_NON_TAXABLE"
        case .dieselOffRoadNonTaxable: "DIESEL_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlendOffRoadNonTaxable: "BIODIESEL_BLEND_OFF_ROAD_NON_TAXABLE"
        case .undefinedFuel: "UNDEFINED_FUEL"
        case .racingFuel: "RACING_FUEL"
        case .midPlus210PercentBlend: "MID_PLUS_2_10_PERCENT_BLEND"
        case .premiumSuper210PercentBlend: "PREMIUM_SUPER_2_10_PERCENT_BLEND"
        case .midPlusEthanol215PercentBlend: "MID_PLUS_ETHANOL_2_15_PERCENT_BLEND"
        case .premiumSuperEthanol215PercentBlend: "PREMIUM_SUPER_ETHANOL_2_15_PERCENT_BLEND"
        case .premiumSuperEthanol77PercentBlend: "PREMIUM_SUPER_ETHANOL_7_7_PERCENT_BLEND"
        case .regularEthanol10PercentBlend: "REGULAR_ETHANOL_10_PERCENT_BLEND"
        case .midPlusEthanol10PercentBlend: "MID_PLUS_ETHANOL_10_PERCENT_BLEND"
        case .premiumSuperEthanol10PercentBlend: "PREMIUM_SUPER_ETHANOL_10_PERCENT_BLEND"
        case .b2DieselBlend2PercentBiodiesel: "B2_DIESEL_BLEND_2_PERCENT_BIODIESEL"
        case .b5DieselBlend5PercentBiodiesel: "B5_DIESEL_BLEND_5_PERCENT_BIODIESEL"
        case .b10DieselBlend10PercentBiodiesel: "B10_DIESEL_BLEND_10_PERCENT_BIODIESEL"
        case .b11DieselBlend11PercentBiodiesel: "B11_DIESEL_BLEND_11_PERCENT_BIODIESEL"
        case .b15DieselBlend15PercentBiodiesel: "B15_DIESEL_BLEND_15_PERCENT_BIODIESEL"
        case .b20DieselBlend20PercentBiodiesel: "B20_DIESEL_BLEND_20_PERCENT_BIODIESEL"
        case .b100DieselBlend100PercentBiodiesel: "B100_DIESEL_BLEND_100_PERCENT_BIODIESEL"
        case .b1DieselBlend1PercentBiodiesel: "B1_DIESEL_BLEND_1_PERCENT_BIODIESEL"
        case .additizedDiesel2: "ADDITIZED_DIESEL_2"
        case .additizedDiesel3: "ADDITIZED_DIESEL_3"
        case .renewableDieselR95: "RENEWABLE_DIESEL_R95"
        case .renewableDieselBiodiesel620Percent: "RENEWABLE_DIESEL_BIODIESEL_6_20_PERCENT"
        case .dieselExhaustFluid: "DIESEL_EXHAUST_FLUID"
        case .premiumDiesel1: "PREMIUM_DIESEL_1"
        case .regularEthanol15PercentBlend: "REGULAR_ETHANOL_15_PERCENT_BLEND"
        case .midPlusEthanol15PercentBlend: "MID_PLUS_ETHANOL_15_PERCENT_BLEND"
        case .premiumSuperEthanol15PercentBlend: "PREMIUM_SUPER_ETHANOL_15_PERCENT_BLEND"
        case .premiumDieselBlendLessThan20PercentBiodiesel: "PREMIUM_DIESEL_BLEND_LESS_THAN_20_PERCENT_BIODIESEL"
        case .premiumDieselBlendGreaterThan20PercentBiodiesel: "PREMIUM_DIESEL_BLEND_GREATER_THAN_20_PERCENT_BIODIESEL"
        case .b75DieselBlend75PercentBiodiesel: "B75_DIESEL_BLEND_75_PERCENT_BIODIESEL"
        case .b99DieselBlend99PercentBiodiesel: "B99_DIESEL_BLEND_99_PERCENT_BIODIESEL"
        case .miscellaneousFuel: "MISCELLANEOUS_FUEL"
        case .jetFuel: "JET_FUEL"
        case .aviationFuelRegular: "AVIATION_FUEL_REGULAR"
        case .aviationFuelPremium: "AVIATION_FUEL_PREMIUM"
        case .aviationFuelJp8: "AVIATION_FUEL_JP8"
        case .aviationFuel4: "AVIATION_FUEL_4"
        case .aviationFuel5: "AVIATION_FUEL_5"
        case .biojetDiesel: "BIOJET_DIESEL"
        case .aviationBiofuelGasoline: "AVIATION_BIOFUEL_GASOLINE"
        case .miscellaneousAviationFuel: "MISCELLANEOUS_AVIATION_FUEL"
        case .marineFuel1: "MARINE_FUEL_1"
        case .marineFuel2: "MARINE_FUEL_2"
        case .marineFuel3: "MARINE_FUEL_3"
        case .marineFuel4: "MARINE_FUEL_4"
        case .marineFuel5: "MARINE_FUEL_5"
        case .marineOther: "MARINE_OTHER"
        case .marineDiesel: "MARINE_DIESEL"
        case .miscellaneousMarineFuel: "MISCELLANEOUS_MARINE_FUEL"
        case .keroseneLowSulfur: "KEROSENE_LOW_SULFUR"
        case .whiteGas: "WHITE_GAS"
        case .heatingOil: "HEATING_OIL"
        case .otherFuelNonTaxable: "OTHER_FUEL_NON_TAXABLE"
        case .keroseneUltraLowSulfur: "KEROSENE_ULTRA_LOW_SULFUR"
        case .keroseneLowSulfurNonTaxable: "KEROSENE_LOW_SULFUR_NON_TAXABLE"
        case .keroseneUltraLowSulfurNonTaxable: "KEROSENE_ULTRA_LOW_SULFUR_NON_TAXABLE"
        case .evc1Level1Charge110V15Amp: "EVC_1_LEVEL_1_CHARGE_110V_15_AMP"
        case .evc2Level2Charge240V1540Amp: "EVC_2_LEVEL_2_CHARGE_240V_15_40_AMP"
        case .evc3Level3Charge480V3PhaseCharge: "EVC_3_LEVEL_3_CHARGE_480V_3_PHASE_CHARGE"
        case .biodieselBlend2PercentOffRoadNonTaxable: "BIODIESEL_BLEND_2_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend5PercentOffRoadNonTaxable: "BIODIESEL_BLEND_5_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend10PercentOffRoadNonTaxable: "BIODIESEL_BLEND_10_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend11PercentOffRoadNonTaxable: "BIODIESEL_BLEND_11_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend15PercentOffRoadNonTaxable: "BIODIESEL_BLEND_15_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend20PercentOffRoadNonTaxable: "BIODIESEL_BLEND_20_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .diesel1OffRoadNonTaxable: "DIESEL_1_OFF_ROAD_NON_TAXABLE"
        case .diesel2OffRoadNonTaxable: "DIESEL_2_OFF_ROAD_NON_TAXABLE"
        case .diesel1PremiumOffRoadNonTaxable: "DIESEL_1_PREMIUM_OFF_ROAD_NON_TAXABLE"
        case .diesel2PremiumOffRoadNonTaxable: "DIESEL_2_PREMIUM_OFF_ROAD_NON_TAXABLE"
        case .additiveDosage: "ADDITIVE_DOSAGE"
        case .ethanolBlendsE16E84: "ETHANOL_BLENDS_E16_E84"
        case .lowOctaneUnl: "LOW_OCTANE_UNL"
        case .blendedDiesel1And2: "BLENDED_DIESEL_1_AND_2"
        case .offRoadRegularNonTaxable: "OFF_ROAD_REGULAR_NON_TAXABLE"
        case .offRoadMidPlusNonTaxable: "OFF_ROAD_MID_PLUS_NON_TAXABLE"
        case .offRoadPremiumSuperNonTaxable: "OFF_ROAD_PREMIUM_SUPER_NON_TAXABLE"
        case .offRoadMidPlus2NonTaxable: "OFF_ROAD_MID_PLUS_2_NON_TAXABLE"
        case .offRoadPremiumSuper2NonTaxable: "OFF_ROAD_PREMIUM_SUPER_2_NON_TAXABLE"
        case .recreationalFuel90Octane: "RECREATIONAL_FUEL_90_OCTANE"
        case .hydrogenH35: "HYDROGEN_H35"
        case .hydrogenH70: "HYDROGEN_H70"
        case .renewableDieselR95OffRoadNonTaxable: "RENEWABLE_DIESEL_R95_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend1PercentOffRoadNonTaxable: "BIODIESEL_BLEND_1_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend75PercentOffRoadNonTaxable: "BIODIESEL_BLEND_75_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend99PercentOffRoadNonTaxable: "BIODIESEL_BLEND_99_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .biodieselBlend100PercentOffRoadNonTaxable: "BIODIESEL_BLEND_100_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .renewableDieselBiodiesel620PercentOffRoadNonTaxable: "RENEWABLE_DIESEL_BIODIESEL_6_20_PERCENT_OFF_ROAD_NON_TAXABLE"
        case .miscellaneousOtherFuel: "MISCELLANEOUS_OTHER_FUEL"
        case .other(let value): value
        }
    }
}

extension Lithic.FuelData.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GALLONS": .gallons
            case "LITERS": .liters
            case "POUNDS": .pounds
            case "KILOGRAMS": .kilograms
            case "IMPERIAL_GALLONS": .imperialGallons
            case "NOT_APPLICABLE": .notApplicable
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gallons: "GALLONS"
        case .liters: "LITERS"
        case .pounds: "POUNDS"
        case .kilograms: "KILOGRAMS"
        case .imperialGallons: "IMPERIAL_GALLONS"
        case .notApplicable: "NOT_APPLICABLE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.FuelData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case regular
        case midPlus
        case premiumSuper
        case midPlus2
        case premiumSuper2
        case ethanol57Blend
        case midPlusEthanol57PercentBlend
        case premiumSuperEthanol57PercentBlend
        case ethanol77PercentBlend
        case midPlusEthanol77PercentBlend
        case greenGasolineRegular
        case greenGasolineMidPlus
        case greenGasolinePremiumSuper
        case regularDiesel2
        case premiumDiesel2
        case regularDiesel1
        case compressedNaturalGas
        case liquidPropaneGas
        case liquidNaturalGas
        case e85
        case reformulated1
        case reformulated2
        case reformulated3
        case reformulated4
        case reformulated5
        case dieselOffRoad1And2NonTaxable
        case dieselOffRoadNonTaxable
        case biodieselBlendOffRoadNonTaxable
        case undefinedFuel
        case racingFuel
        case midPlus210PercentBlend
        case premiumSuper210PercentBlend
        case midPlusEthanol215PercentBlend
        case premiumSuperEthanol215PercentBlend
        case premiumSuperEthanol77PercentBlend
        case regularEthanol10PercentBlend
        case midPlusEthanol10PercentBlend
        case premiumSuperEthanol10PercentBlend
        case b2DieselBlend2PercentBiodiesel
        case b5DieselBlend5PercentBiodiesel
        case b10DieselBlend10PercentBiodiesel
        case b11DieselBlend11PercentBiodiesel
        case b15DieselBlend15PercentBiodiesel
        case b20DieselBlend20PercentBiodiesel
        case b100DieselBlend100PercentBiodiesel
        case b1DieselBlend1PercentBiodiesel
        case additizedDiesel2
        case additizedDiesel3
        case renewableDieselR95
        case renewableDieselBiodiesel620Percent
        case dieselExhaustFluid
        case premiumDiesel1
        case regularEthanol15PercentBlend
        case midPlusEthanol15PercentBlend
        case premiumSuperEthanol15PercentBlend
        case premiumDieselBlendLessThan20PercentBiodiesel
        case premiumDieselBlendGreaterThan20PercentBiodiesel
        case b75DieselBlend75PercentBiodiesel
        case b99DieselBlend99PercentBiodiesel
        case miscellaneousFuel
        case jetFuel
        case aviationFuelRegular
        case aviationFuelPremium
        case aviationFuelJp8
        case aviationFuel4
        case aviationFuel5
        case biojetDiesel
        case aviationBiofuelGasoline
        case miscellaneousAviationFuel
        case marineFuel1
        case marineFuel2
        case marineFuel3
        case marineFuel4
        case marineFuel5
        case marineOther
        case marineDiesel
        case miscellaneousMarineFuel
        case keroseneLowSulfur
        case whiteGas
        case heatingOil
        case otherFuelNonTaxable
        case keroseneUltraLowSulfur
        case keroseneLowSulfurNonTaxable
        case keroseneUltraLowSulfurNonTaxable
        case evc1Level1Charge110V15Amp
        case evc2Level2Charge240V1540Amp
        case evc3Level3Charge480V3PhaseCharge
        case biodieselBlend2PercentOffRoadNonTaxable
        case biodieselBlend5PercentOffRoadNonTaxable
        case biodieselBlend10PercentOffRoadNonTaxable
        case biodieselBlend11PercentOffRoadNonTaxable
        case biodieselBlend15PercentOffRoadNonTaxable
        case biodieselBlend20PercentOffRoadNonTaxable
        case diesel1OffRoadNonTaxable
        case diesel2OffRoadNonTaxable
        case diesel1PremiumOffRoadNonTaxable
        case diesel2PremiumOffRoadNonTaxable
        case additiveDosage
        case ethanolBlendsE16E84
        case lowOctaneUnl
        case blendedDiesel1And2
        case offRoadRegularNonTaxable
        case offRoadMidPlusNonTaxable
        case offRoadPremiumSuperNonTaxable
        case offRoadMidPlus2NonTaxable
        case offRoadPremiumSuper2NonTaxable
        case recreationalFuel90Octane
        case hydrogenH35
        case hydrogenH70
        case renewableDieselR95OffRoadNonTaxable
        case biodieselBlend1PercentOffRoadNonTaxable
        case biodieselBlend75PercentOffRoadNonTaxable
        case biodieselBlend99PercentOffRoadNonTaxable
        case biodieselBlend100PercentOffRoadNonTaxable
        case renewableDieselBiodiesel620PercentOffRoadNonTaxable
        case miscellaneousOtherFuel
        case other(String)
    }
}

extension Lithic.FuelData {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gallons
        case liters
        case pounds
        case kilograms
        case imperialGallons
        case notApplicable
        case unknown
        case other(String)
    }
}
