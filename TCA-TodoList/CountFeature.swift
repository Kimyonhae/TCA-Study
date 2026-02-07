import Foundation
import ComposableArchitecture

@Reducer
struct CountFeature {
    @Dependency(\.numberFact) var numberFact
    
    @ObservableState
    struct State: Equatable {
        var count: Int = 0
        var numberFact: String?
    }
    
    enum Action {
        case decrementButtonTapped
        case incrementButtonTapped
        case numberFactButtonTapped
        case numberFactResponse(String)
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .decrementButtonTapped:
                state.count -= 1
                return .none
            case .incrementButtonTapped:
                state.count += 1
                return .none
            case .numberFactButtonTapped:
                return .run { [count = state.count] send in
                    var fact: String
                    do {
                        fact = try await self.numberFact.fetch(count)
                    } catch {
                        fact = "값이 없습니다"
                        debugPrint("Error : \(error)")
                    }
                    
                    await send(.numberFactResponse(fact))
                }
            case .numberFactResponse(let fact):
                state.numberFact = fact
                return .none
            }
        }
    }
}
