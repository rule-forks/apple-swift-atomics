#ifndef ATOMICS_REFERENCES_INCLUDED
#define ATOMICS_REFERENCES_INCLUDED 1

#include "_AtomicsShims.h"

// Strong references. `_AtomicsReferences` implements these functions over `Reference.Atomic`.
// `Atomics` calls them through this header and not by importing that module: the import would bring the
// module Synchronization into view of the users of `Atomics`, and `Int.AtomicRepresentation` would be ambiguous there.
//
// `storage` is 2 words, aligned as `DoubleWord`. A pointer returned, or written to `original`, is retained.
SWIFTATOMIC_SHIMS_EXPORT void _sa_reference_initialize(void * _Nonnull storage, void * _Nullable value);
SWIFTATOMIC_SHIMS_EXPORT void * _Nullable _sa_reference_dispose(void * _Nonnull storage);
SWIFTATOMIC_SHIMS_EXPORT void * _Nullable _sa_reference_load(void * _Nonnull storage);
SWIFTATOMIC_SHIMS_EXPORT void * _Nullable _sa_reference_exchange(void * _Nonnull storage, void * _Nullable desired);
SWIFTATOMIC_SHIMS_EXPORT bool _sa_reference_compare_exchange(
  void * _Nonnull storage,
  void * _Nullable expected,
  void * _Nullable desired,
  void * _Nullable * _Nonnull original);

#endif
