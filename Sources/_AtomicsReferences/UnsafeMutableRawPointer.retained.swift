internal import Reference
internal import _AtomicsShims

private typealias Cell = Reference.Atomic<AnyObject>

extension UnsafeMutableRawPointer {
    fileprivate var cell: UnsafeMutablePointer<Cell> { unsafe assumingMemoryBound(to: Cell.self) }

    fileprivate var object: AnyObject { unsafe Unmanaged<AnyObject>.fromOpaque(self).takeUnretainedValue() }

    fileprivate static func retained(_ object: AnyObject?) -> Self? {
        guard let object else { return nil }
        return unsafe Unmanaged.passRetained(object).toOpaque()
    }
}

@c @implementation
@unsafe public func _sa_reference_initialize(_ storage: UnsafeMutableRawPointer, _ value: UnsafeMutableRawPointer?) {
    unsafe storage.initializeMemory(as: Cell.self, to: Cell(value?.object))
}

@c @implementation
@unsafe public func _sa_reference_dispose(_ storage: UnsafeMutableRawPointer) -> UnsafeMutableRawPointer? {
    unsafe .retained(storage.cell.move().exchange(nil))
}

@c @implementation
@unsafe public func _sa_reference_load(_ storage: UnsafeMutableRawPointer) -> UnsafeMutableRawPointer? {
    unsafe .retained(storage.cell.pointee.load())
}

@c @implementation
@unsafe public func _sa_reference_exchange(
    _ storage: UnsafeMutableRawPointer,
    _ desired: UnsafeMutableRawPointer?
) -> UnsafeMutableRawPointer? {
    unsafe .retained(storage.cell.pointee.exchange(desired?.object))
}

@c @implementation
@unsafe public func _sa_reference_compare_exchange(
    _ storage: UnsafeMutableRawPointer,
    _ expected: UnsafeMutableRawPointer?,
    _ desired: UnsafeMutableRawPointer?,
    _ original: UnsafeMutablePointer<UnsafeMutableRawPointer?>
) -> Bool {
    let result = unsafe storage.cell.pointee.exchange(desired?.object, expecting: expected?.object)
    unsafe original.initialize(to: .retained(result.original))
    return result.exchanged
}
