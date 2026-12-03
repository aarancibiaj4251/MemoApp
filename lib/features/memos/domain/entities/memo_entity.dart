import 'dart:typed_data';

import 'package:flutter/painting.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'memo_entity.freezed.dart';

@Freezed(
  copyWith: false,
  equal: true,
  makeCollectionsUnmodifiable: false,
)
abstract class MemoEntity with _$MemoEntity {

  factory MemoEntity({
    required String id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    required Uint8List image,
    required List<String> sentences,
    required Color color,
  }) = _MemoEntity;
}

extension MemoEntityX on MemoEntity {
  void addSentence(String sentence) => sentences.add(sentence);
  int get count => sentences.length;
}