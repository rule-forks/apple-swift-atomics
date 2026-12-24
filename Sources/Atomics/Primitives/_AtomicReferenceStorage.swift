internal import _AtomicsShims

extension UnsafeMutableRawPointer {
    fileprivate static func unretained(_ object: AnyObject?) -> Self? {
        guard let object else { return nil }
        return unsafe Unmanaged.passUnretained(object).toOpaque()
    }

    fileprivate var consumed: AnyObject { unsafe Unmanaged<AnyObject>.fromOpaque(self).takeRetainedValue() }
}

@usableFromInline
internal struct _AtomicReferenceStorage {
    internal var _storage: DoubleWord

    @usableFromInline
    internal init(_ value: __owned AnyObject?) {
        _storage = DoubleWord(first: 0, second: 0)
        withExtendedLifetime(value) { unsafe _sa_reference_initialize(&_storage, .unretained(value)) }
    }
}

extension _AtomicReferenceStorage {
    @usableFromInline
    internal func dispose() -> AnyObject? {
        var copy = _storage
        return unsafe _sa_reference_dispose(&copy)?.consumed
    }

    @usableFromInline
    internal static func atomicLoad(
        at pointer: UnsafeMutablePointer<Self>
    ) -> AnyObject? {
        unsafe _sa_reference_load(pointer)?.consumed
    }

    @usableFromInline
    internal static func atomicExchange(
        _ desired: __owned AnyObject?,
        at pointer: UnsafeMutablePointer<Self>
    ) -> AnyObject? {
        withExtendedLifetime(desired) { unsafe _sa_reference_exchange(pointer, .unretained(desired))?.consumed }
    }

    @usableFromInline
    internal static func atomicCompareExchange(
        expected: AnyObject?,
        desired: __owned AnyObject?,
        at pointer: UnsafeMutablePointer<Self>
    ) -> (exchanged: Bool, original: AnyObject?) {
        var original: UnsafeMutableRawPointer?
        let exchanged = withExtendedLifetime((expected, desired)) {
            unsafe _sa_reference_compare_exchange(pointer, .unretained(expected), .unretained(desired), &original)
        }
        return unsafe (exchanged, original?.consumed)
    }
}
