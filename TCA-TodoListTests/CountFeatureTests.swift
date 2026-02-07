import ComposableArchitecture
import XCTest

@testable import TCA_TodoList

@MainActor
final class CountFeatureTests: XCTestCase {
    
    let testStore: TestStore<CountFeature.State, CountFeature.Action> =
        TestStore(initialState: CountFeature.State()) {
            CountFeature()
        } withDependencies: {
            $0.numberFact.fetch = { _ in "값이 없습니다" }
        }
    
    func testDecrementAndIncrementButton() async throws {
        await testStore.send(.decrementButtonTapped) {
            $0.count = -1
        }
        
        await testStore.send(.incrementButtonTapped) {
            $0.count = 0
        }
    }
    
    
    func testNumberFactButton() async {
        await testStore.send(.numberFactButtonTapped)
        
        await testStore.receive(\.numberFactResponse, timeout: .seconds(2)) {
            $0.numberFact = "값이 없습니다"
        }
    }
}
