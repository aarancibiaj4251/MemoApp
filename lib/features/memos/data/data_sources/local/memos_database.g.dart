// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memos_database.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(memosDatabase)
final memosDatabaseProvider = MemosDatabaseProvider._();

final class MemosDatabaseProvider
    extends $FunctionalProvider<MemosDatabase, MemosDatabase, MemosDatabase>
    with $Provider<MemosDatabase> {
  MemosDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'memosDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$memosDatabaseHash();

  @$internal
  @override
  $ProviderElement<MemosDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MemosDatabase create(Ref ref) {
    return memosDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MemosDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MemosDatabase>(value),
    );
  }
}

String _$memosDatabaseHash() => r'5511b17eebe535712879d06c028febbd4c89c7c6';
