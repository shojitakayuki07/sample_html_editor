import 'package:appflowy_editor/appflowy_editor.dart';
import 'package:flutter/material.dart';

class AppFlowyEmailEditorScreen extends StatefulWidget {
  const AppFlowyEmailEditorScreen({super.key});

  @override
  State<AppFlowyEmailEditorScreen> createState() =>
      _AppFlowyEmailEditorScreenState();
}

class _AppFlowyEmailEditorScreenState extends State<AppFlowyEmailEditorScreen> {
  late EditorState editorState;
  final TextEditingController _toController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();

  @override
  void initState() {
    super.initState();
    editorState = EditorState.blank();
  }

  @override
  void dispose() {
    editorState.dispose();
    _toController.dispose();
    _subjectController.dispose();
    super.dispose();
  }

  void _sendEmail() {
    final to = _toController.text;
    final subject = _subjectController.text;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('メール送信 (AppFlowy)'),
        content: Text('宛先: $to\n件名: $subject\n\n本文が作成されました。'),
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
        title: const Text('新規メール (AppFlowy)'),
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
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      const SizedBox(width: 8),
                      // 見出しボタン
                      IconButton(
                        icon: const Icon(Icons.title),
                        tooltip: '見出し',
                        onPressed: () async {
                          await editorState.formatNode(
                            null,
                            (node) => node.copyWith(
                              type: HeadingBlockKeys.type,
                              attributes: {
                                HeadingBlockKeys.level: 2,
                              },
                            ),
                          );
                        },
                      ),
                      // 太字ボタン
                      IconButton(
                        icon: const Icon(Icons.format_bold),
                        tooltip: '太字',
                        onPressed: () {
                          editorState.toggleAttribute(
                            AppFlowyRichTextKeys.bold,
                          );
                        },
                      ),
                      // 斜体ボタン
                      IconButton(
                        icon: const Icon(Icons.format_italic),
                        tooltip: '斜体',
                        onPressed: () {
                          editorState.toggleAttribute(
                            AppFlowyRichTextKeys.italic,
                          );
                        },
                      ),
                      // 下線ボタン
                      IconButton(
                        icon: const Icon(Icons.format_underline),
                        tooltip: '下線',
                        onPressed: () {
                          editorState.toggleAttribute(
                            AppFlowyRichTextKeys.underline,
                          );
                        },
                      ),
                      // 取り消し線ボタン
                      IconButton(
                        icon: const Icon(Icons.format_strikethrough),
                        tooltip: '取り消し線',
                        onPressed: () {
                          editorState.toggleAttribute(
                            AppFlowyRichTextKeys.strikethrough,
                          );
                        },
                      ),
                      // 箇条書きボタン
                      IconButton(
                        icon: const Icon(Icons.format_list_bulleted),
                        tooltip: '箇条書き',
                        onPressed: () async {
                          await editorState.formatNode(
                            null,
                            (node) => node.copyWith(
                              type: BulletedListBlockKeys.type,
                            ),
                          );
                        },
                      ),
                      // 番号付きリストボタン
                      IconButton(
                        icon: const Icon(Icons.format_list_numbered),
                        tooltip: '番号付きリスト',
                        onPressed: () async {
                          await editorState.formatNode(
                            null,
                            (node) => node.copyWith(
                              type: NumberedListBlockKeys.type,
                            ),
                          );
                        },
                      ),
                      // 引用ボタン
                      IconButton(
                        icon: const Icon(Icons.format_quote),
                        tooltip: '引用',
                        onPressed: () async {
                          await editorState.formatNode(
                            null,
                            (node) => node.copyWith(
                              type: QuoteBlockKeys.type,
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
              ),
            ),

            // エディタ
            Expanded(
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: AppFlowyEditor(
                  editorState: editorState,
                  editorStyle: EditorStyle.desktop(
                    padding: const EdgeInsets.all(0),
                    cursorColor: Theme.of(context).colorScheme.primary,
                    selectionColor:
                        Theme.of(context).colorScheme.primary.withOpacity(0.2),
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
