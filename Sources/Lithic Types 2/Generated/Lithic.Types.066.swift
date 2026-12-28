public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacktestListItem: Hashable, Sendable, JSON.Coded {
        public var backtestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var simulationParameters: Lithic.BacktestSimulationParameters
        public var status: Lithic.BacktestListItem.Status
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            backtestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            simulationParameters: Lithic.BacktestSimulationParameters,
            status: Lithic.BacktestListItem.Status,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.backtestToken = backtestToken
            self.simulationParameters = simulationParameters
            self.status = status
            self.created = created
        }
    }
}

extension Lithic.BacktestListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "RUNNING": .running
            case "SUCCESS": .success
            case "FAILURE": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .running: "RUNNING"
        case .success: "SUCCESS"
        case .failure: "FAILURE"
        case .other(let value): value
        }
    }
}

extension Lithic.BacktestListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case success
        case failure
        case other(String)
    }
}
