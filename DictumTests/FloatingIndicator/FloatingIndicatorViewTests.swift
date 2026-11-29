@testable import Dictum
import Testing

@MainActor
struct FloatingIndicatorViewTests {
    @Test
    func `level bars animate while recording`() {
        #expect(FloatingIndicatorView.animatesLevels(in: .recording))
    }

    @Test(arguments: [AppState.idle, .warmingUp, .transcribing, .processingLLM, .error("failed")])
    func `level bars stay paused outside recording`(state: AppState) {
        #expect(!FloatingIndicatorView.animatesLevels(in: state))
    }
}
