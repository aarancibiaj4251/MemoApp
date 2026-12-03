// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memos_repository_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(memosRepository)
final memosRepositoryProvider = MemosRepositoryProvider._();

final class MemosRepositoryProvider
    extends
        $FunctionalProvider<MemosRepository, MemosRepository, MemosRepository>
    with $Provider<MemosRepository> {
  MemosRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'memosRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$memosRepositoryHash();

  @$internal
  @override
  $ProviderElement<MemosRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MemosRepository create(Ref ref) {
    return memosRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MemosRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MemosRepository>(value),
    );
  }
}

String _$memosRepositoryHash() => r'f2cef84e4a4a954667ec5319cc388278b6e04d3c';
