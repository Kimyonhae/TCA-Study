import SwiftUI
import ComposableArchitecture

struct ContentView: View {
    let store: StoreOf<CountFeature>
    
    var body: some View {
        Form {
          Section {
              Text("\(store.count)")
              Button("Decrement") { store.send(.decrementButtonTapped) }
              Button("Increment") { store.send(.incrementButtonTapped) }
          }

          Section {
              Button("Number fact") { store.send(.numberFactButtonTapped) }
          }
          
          if let fact = store.numberFact {
              Text(fact)
          }
        }
    }
}

#Preview {
    ContentView(
        store: Store(
            initialState: CountFeature.State(),
            reducer: {
                CountFeature()
            }
        )
    )
}
