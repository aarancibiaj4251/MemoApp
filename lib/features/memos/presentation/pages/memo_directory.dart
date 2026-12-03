import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:nihongo_memo/features/memos/presentation/controllers/memos_controller.dart';
import 'package:nihongo_memo/features/memos/presentation/widgets/memo_card.dart';
import 'package:nihongo_memo/features/memos/presentation/widgets/memo_sentences.dart';
import 'package:nihongo_memo/features/memos/data/models/memo.dart';
import 'package:nihongo_memo/core/utils/constants.dart';
import 'package:nihongo_memo/core/utils/functions.dart';
import 'package:nihongo_memo/core/utils/helpers.dart';

class MemoDirectory extends ConsumerWidget {
  const MemoDirectory({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String memoId = ModalRoute.of(context)!.settings.arguments as String;
    final memosStreamValue = ref.watch(getMemoProvider(memoId));
    // Todo : Remove this 2 lines and use the provider instead
    final memoBox = Hive.box(MEMO_ENTITY); 
    final memo = getMEmoById(memoId);

    TextEditingController controller = TextEditingController();

    void addSentence() {
      final sentence = controller.text;
      if (sentence.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter a sentence')),
        );
        return;
      }
      memo.sentences = [...memo.sentences, sentence];
      memoBox.put(memo.id, memo);
      controller.clear();
    }

    return memosStreamValue
    .when(
      data: (memo) => Scaffold(
      appBar: AppBar(
        title: Text('Learning topic', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: Colors.deepPurple[200],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        // spacing: 10,
        children: [
          Expanded(
            child: Container(
              // height: 400,
              margin: EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.all(25),
              child: MemoCard(name: memo.name, image: memo.image,),
            ),
          ),
          
          Expanded(child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(40, 0, 10, 15),
                child: SizedBox(
                  height: 40,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          maxLength: 50,
                          controller: controller,
                        ),
                      ),
                      IconButton.filled(
                        onPressed: () => addSentence(), icon: Icon(Icons.add),
                        color: const Color.fromARGB(255, 247, 179, 6), 
                        // statesController: ,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: ValueListenableBuilder(
                    valueListenable: Hive.box(MEMO_ENTITY).listenable(),
                    builder:(context, value, child) {
                      final memoEntity = value.get(memoId) as Memo;
                      return MemoSentences(sentences: orderList(memoEntity.sentences), memoId: memoId);
                    },
                  ),
                ),
              ),
            ],
          ),)
        ],
      ),
    ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(child: Text('Error: $error')),
    );
  }
}
