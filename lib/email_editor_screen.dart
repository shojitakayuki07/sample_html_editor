import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';

class EmailEditorScreen extends StatefulWidget {
  const EmailEditorScreen({super.key});

  @override
  State<EmailEditorScreen> createState() => _EmailEditorScreenState();
}

class _EmailEditorScreenState extends State<EmailEditorScreen> {
  late QuillController _controller;
  final TextEditingController _toController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final FocusNode _editorFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = QuillController.basic();
  }

  @override
  void dispose() {
    _controller.dispose();
    _toController.dispose();
    _subjectController.dispose();
    _editorFocusNode.dispose();
    super.dispose();
  }

  void _sendEmail() {
    final to = _toController.text;
    final subject = _subjectController.text;
    final content = _controller.document.toPlainText();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('メール送信'),
        content: Text(
            '宛先: $to\n件名: $subject\n\n本文プレビュー:\n${content.substring(0, content.length > 50 ? 50 : content.length)}...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('閉じる'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('新規メール'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.attach_file),
            onPressed: () {},
            tooltip: '添付ファイル',
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: _sendEmail,
            tooltip: '送信',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 宛先フィールド
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(
                    width: 48,
                    child: Text(
                      '宛先:',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _toController,
                      decoration: const InputDecoration(
                        hintText: 'example@email.com',
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 件名フィールド
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(
                    width: 48,
                    child: Text(
                      '件名:',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _subjectController,
                      decoration: const InputDecoration(
                        hintText: '件名を入力',
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ツールバー
            Container(
              height: 56,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: QuillSimpleToolbar(
                  controller: _controller,
                ),
              ),
            ),

            // エディタ
            Expanded(
              child: Container(
                color: Colors.white,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: QuillEditor.basic(
                    controller: _controller,
                    focusNode: _editorFocusNode,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
