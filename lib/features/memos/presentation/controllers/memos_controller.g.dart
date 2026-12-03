// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memos_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(memosController)
final memosControllerProvider = MemosControllerProvider._();

final class MemosControllerProvider
    extends
        $FunctionalProvider<MemosController, MemosController, MemosController>
    with $Provider<MemosController> {
  MemosControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'memosControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$memosControllerHash();

  @$internal
  @override
  $ProviderElement<MemosController> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MemosController create(Ref ref) {
    return memosController(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MemosController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MemosController>(value),
    );
  }
}

String _$memosControllerHash() => r'5a194466d938c7d6726f3e63869f026b178aafbb';

@ProviderFor(addMemo)
final addMemoProvider = AddMemoFamily._();

final class AddMemoProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  AddMemoProvider._({
    required AddMemoFamily super.from,
    required MemoEntity super.argument,
  }) : super(
         retry: null,
         name: r'addMemoProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addMemoHash();

  @override
  String toString() {
    return r'addMemoProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as MemoEntity;
    return addMemo(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AddMemoProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addMemoHash() => r'56ac7e8ed08c8eb6f6f437bc28ece7f199603c5b';

final class AddMemoFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, MemoEntity> {
  AddMemoFamily._()
    : super(
        retry: null,
        name: r'addMemoProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AddMemoProvider call(MemoEntity memo) =>
      AddMemoProvider._(argument: memo, from: this);

  @override
  String toString() => r'addMemoProvider';
}

@ProviderFor(getMemo)
final getMemoProvider = GetMemoFamily._();

final class GetMemoProvider
    extends
        $FunctionalProvider<
          AsyncValue<MemoEntity>,
          MemoEntity,
          FutureOr<MemoEntity>
        >
    with $FutureModifier<MemoEntity>, $FutureProvider<MemoEntity> {
  GetMemoProvider._({
    required GetMemoFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'getMemoProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getMemoHash();

  @override
  String toString() {
    return r'getMemoProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MemoEntity> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<MemoEntity> create(Ref ref) {
    final argument = this.argument as String;
    return getMemo(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetMemoProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getMemoHash() => r'2878eec44821919d5e9b08744623fd65de8f29c4';

final class GetMemoFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MemoEntity>, String> {
  GetMemoFamily._()
    : super(
        retry: null,
        name: r'getMemoProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetMemoProvider call(String id) =>
      GetMemoProvider._(argument: id, from: this);

  @override
  String toString() => r'getMemoProvider';
}
