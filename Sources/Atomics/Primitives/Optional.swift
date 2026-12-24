extension Optional {
    @_transparent @_alwaysEmitIntoClient
    internal var _forced: Wrapped {
        guard let self else { preconditionFailure("Unexpectedly found nil while unwrapping an Optional value") }
        return self
    }
}
