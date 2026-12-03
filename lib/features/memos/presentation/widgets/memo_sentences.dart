import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:nihongo_memo/core/utils/constants.dart';
import 'package:nihongo_memo/core/utils/functions.dart';

class MemoSentences extends StatelessWidget {
  final List<String> sentences;
  final String memoId;
  const MemoSentences({super.key, required this.sentences, required this.memoId});

  @override
  Widget build(BuildContext context) {
    final memoBox = Hive.box(MEMO_ENTITY);
    final memo = getMEmoById(memoId);

    deleteSentence(int index) {
      sentences.removeAt(index);
      memo.sentences = sentences;
      memoBox.put(memo.id, memo);
    }

    return ListView.builder(
                    itemCount: sentences.length,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.deepPurple[400]
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              sentences[index],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600
                              ),
                            ),
                            GestureDetector(
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.deepPurple[500],
                                  borderRadius: BorderRadius.circular(50)
                                ),
                                child: Icon(
                                  Icons.delete_outline, 
                                  color: const Color.fromARGB(255, 247, 179, 6), 
                                  size: 20,),
                              ),
                              onTap: () {
                                deleteSentence(index);
                              },
                            )
                          ],
                        ),
                      );
                    },
                  );
  }
}