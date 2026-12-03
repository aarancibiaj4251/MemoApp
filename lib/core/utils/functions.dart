import 'package:flutter/material.dart';
import 'package:flutter_neat_and_clean_calendar/flutter_neat_and_clean_calendar.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:nihongo_memo/features/memos/presentation/widgets/memo_create_form.dart';
import 'package:nihongo_memo/features/memos/data/models/memo.dart';
import 'package:nihongo_memo/core/utils/constants.dart';

Future<void> createMemoDialog(BuildContext context) async {

  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('メモを作成'),
        content: const SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              MemoCreateForm(),
            ],
          ),
        ),
        actions: <Widget>[],
      );
    },
  );
}

List<NeatCleanCalendarEvent> buildMemos(Iterable<dynamic> memos) {
  return memos.map((memo) => 
      NeatCleanCalendarEvent
      (   memo.name,
          startTime: memo.createdAt,
          endTime: memo.createdAt,
          color: memo.color,
          metadata: Map<String, Memo>.from({ '${memo.id}': memo }),
      )
  )
  .toList();
}

Memo getMEmoById(String memoId) {
  final memoBox = Hive.box(MEMO_ENTITY);
  final memo = memoBox.get(memoId) as Memo;
  return memo;
}