extension RawRepresentable {
    @_transparent @_alwaysEmitIntoClient
    internal var _atomicRawValue: RawValue { self.rawValue }
}
