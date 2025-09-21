//
//  Reducer.swift
//  reduxLib
//
//  Created by Anna Radoutska on 21.09.2025.
//

public typealias Reducer<StateType: State> = (_ action: Action, _ state: StateType?) -> StateType
