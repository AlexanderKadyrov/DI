import Foundation

public protocol DIKey {
    
    associatedtype Value
    
    static var currentValue: Value { get set }
}
