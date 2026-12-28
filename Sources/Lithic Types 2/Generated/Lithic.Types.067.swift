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
    public struct BacktestResults: Hashable, Sendable, JSON.Coded {
        public var backtestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var simulationParameters: Lithic.BacktestSimulationParameters
        public var results: Lithic.BacktestResults.Results
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            backtestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            simulationParameters: Lithic.BacktestSimulationParameters,
            results: Lithic.BacktestResults.Results,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.backtestToken = backtestToken
            self.simulationParameters = simulationParameters
            self.results = results
            self.created = created
        }
    }
}

extension Lithic.BacktestResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var currentVersion: Lithic.BacktestStats?
        public var draftVersion: Lithic.BacktestStats?

        public init(currentVersion: Lithic.BacktestStats? = nil, draftVersion: Lithic.BacktestStats? = nil) {
            self.currentVersion = currentVersion
            self.draftVersion = draftVersion
        }
    }
}
