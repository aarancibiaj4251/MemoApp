import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:nihongo_memo/features/memos/data/models/memo.dart';
import 'package:nihongo_memo/core/utils/helpers.dart';
import 'package:nihongo_memo/features/memos/presentation/controllers/memos_controller.dart';


class MemoCreateForm extends ConsumerStatefulWidget {
  const MemoCreateForm({super.key, dynamic file});
  final dynamic file = null;

  @override
  ConsumerState<MemoCreateForm> createState() => _MemoCreateFormState();
}

class _MemoCreateFormState extends ConsumerState<MemoCreateForm> {
  final _formKey = GlobalKey<FormState>();
  late PlatformFile? file;
  

  @override
  void initState() {
    super.initState();
    file = widget.file;
  }

  validator(String? value) {
    if (value == null || value.isEmpty) {
      return 'メモを入力してください';
    }
    return null;
  }

  @override
  void dispose() {
    super.dispose();
  }

  void onPressed() async {

    var state = _formKey.currentState;

    if (state!.validate()) {
      Navigator.of(context).pop();
      var first = state.fields.first;

      var memo = Memo(
        id: createUUID(),
        name: first.value,
        color: randomColor(),
      );
      if (file != null) {
        var bytesFile = await file!.readAsBytes();
        memo.image = bytesFile;
      }

      await ref.read(memosControllerProvider).addMemo(memo.toEntity());

      Navigator.pushNamed(context, '/directory', arguments: memo.id);
    } else {
      state.validate();
    }
  }

  Widget validateFile() {
    if (file != null) {
      return Text('File name: ${file?.name}');
    }
    return Text("");
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          TextFormField(
            autofocus: true,
            maxLength: 20,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'メモを入力ください',
            ),
            validator: (e) => validator(e),
          ),
          OutlinedButton(
            onPressed: () async {
              var choosenFile = await FilePicker.pickFile(
                type: FileType.image,
                allowedExtensions: ['jpeg', 'png'],
              );
              if (choosenFile != null) {
                setState(() {
                  file = choosenFile;
                });
              }
            },
            child: Flex(
              direction: Axis.horizontal,
              children: [
                IconButton(icon: Icon(Icons.upload), onPressed: () => {}),
                Text("イメージを検索する"),
              ],
            ),
          ),
          validateFile(),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
            child: ElevatedButton(
              onPressed: onPressed,
              child: const Text('保存する'),
            ),
          ),
        ],
      ),
    );
  }
}
