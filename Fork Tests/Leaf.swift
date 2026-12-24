// Added by rule-forks. This file is not in the original.

import Atomics

final class Leaf: AtomicReference {
    let onEnd: @Sendable () -> Void

    init(onEnd: @escaping @Sendable () -> Void) { self.onEnd = onEnd }

    deinit { onEnd() }
}
