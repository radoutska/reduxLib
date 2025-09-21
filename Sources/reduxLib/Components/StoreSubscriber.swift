//
//  StoreSubscriber.swift
//  reduxLib
//
//  Created by Anna Radoutska on 21.09.2025.
//

public protocol StoreSubscriber: AnySubscriber {
    associatedtype StateType
    func newState(state: StateType)
}

public protocol AnySubscriber: AnyObject {
    func _newState(state: Any)
}

extension StoreSubscriber {
    public func _newState(state: Any) {
        if let typedState = state as? StateType {
            newState(state: typedState)
        }
    }
}
