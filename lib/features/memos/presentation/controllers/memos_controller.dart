import 'package:nihongo_memo/features/memos/data/repositories/memos_repository_impl.dart';
import 'package:nihongo_memo/features/memos/domain/entities/memo_entity.dart';
import 'package:nihongo_memo/features/memos/domain/usecases/add_memo.dart';
import 'package:nihongo_memo/features/memos/domain/usecases/get_memo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'memos_controller.g.dart';

class MemosController {
  final AddMemo _addMemo;
  final GetMemo _getMemo;
  MemosController(
    this._addMemo,
    this._getMemo
  );

  Future<void> addMemo(MemoEntity memo) async {
    return await _addMemo(memo);
  }

  Future<MemoEntity> getMemo(String id) async {
    return await _getMemo(id);
  }
}

@riverpod
MemosController memosController(Ref ref) {
  final memoRepository = ref.watch(memosRepositoryProvider);
  final _addMemo = AddMemo(memoRepository);
  final _getMemo = GetMemo(memoRepository);
  return MemosController(
    _addMemo,
    _getMemo
  );
}

@riverpod
Future<void> addMemo(Ref ref, MemoEntity memo) async {
  final memosController = ref.watch(memosControllerProvider);
  return await memosController.addMemo(memo);
}

@riverpod
Future<MemoEntity> getMemo(Ref ref, String id) async {
  final memosController = ref.watch(memosControllerProvider);
  return await memosController.getMemo(id);
}