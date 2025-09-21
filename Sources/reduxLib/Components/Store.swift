//
//  Store.swift
//  reduxLib
//
//  Created by Anna Radoutska on 21.09.2025.
//

public class Store<StoreState: State> {
    private let reducer: Reducer<StoreState>
    private var state: StoreState?
    private var subscribers: [AnySubscriber] = []
    
    public init(reducer: @escaping Reducer<StoreState>, state: StoreState?) {
        self.reducer = reducer
        self.state = state
    }
    
    public func dispatch(_ action: Action) {
        state = reducer(action, state)
        subscribers.forEach {
            $0._newState(state: state!)
        }
    }
    
    public func subscribe(_ newSubscriber: AnySubscriber) {
        subscribers.append(newSubscriber)
        subscribers.forEach {
            $0._newState(state: state!)
        }
    }
    
    public func unsubscribe(_ subscriber: AnySubscriber) {
        for (index, value ) in subscribers.enumerated() where value === subscriber {
            if index < subscribers.count {
                self.subscribers.remove(at: index)
            }
        }
    }
}
