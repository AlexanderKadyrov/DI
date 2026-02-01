import Foundation

@propertyWrapper
public struct DI<T> {
    
    private let keyPath: WritableKeyPath<DIStorage, T>
    
    public var wrappedValue: T {
        get { DIStorage[keyPath] }
        set { DIStorage[keyPath] = newValue }
    }
    
    public init(_ keyPath: WritableKeyPath<DIStorage, T>) {
        self.keyPath = keyPath
    }
}
