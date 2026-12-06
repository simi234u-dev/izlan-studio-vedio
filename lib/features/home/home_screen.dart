import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../editor/editor_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _prompt = TextEditingController();
  final List<PlatformFile> _assets = [];
  String _ratio = '9:16';
  String _quality = '1080p';

  @override
  void dispose() { _prompt.dispose(); super.dispose(); }

  Future<void> _pickAssets() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true, type: FileType.media, withData: false,
    );
    if (result != null && mounted) setState(() => _assets.addAll(result.files));
  }

  void _openEditor() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => EditorScreen(
        prompt: _prompt.text.trim(),
        assetNames: _assets.map((e) => e.name).toList(),
        aspectRatio: _ratio,
        quality: _quality,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('CINEMOTION', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        Text('AI STUDIO  •  v0.2.0', style: TextStyle(fontSize: 10, color: Colors.white60)),
      ])),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(colors: [Color(0xFF1A3151), Color(0xFF17172F), Color(0xFF251C42)]),
          border: Border.all(color: const Color(0xFF405477)),
        ), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Icon(Icons.auto_awesome, color: Color(0xFF8CCBFF)), SizedBox(width: 8), Text('استوديو صناعة الفيديو')]),
          SizedBox(height: 12),
          Text('حوّل فكرتك إلى مشاهد متحركة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
          SizedBox(height: 6),
          Text('اكتب وصف الفيديو، أضف وسائطك، ثم انتقل إلى مساحة التحرير.', style: TextStyle(color: Colors.white70, height: 1.6)),
        ])),
        const SizedBox(height: 22),
        const Text('وصف الفيديو / PROMPT', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(controller: _prompt, minLines: 4, maxLines: 8,
          decoration: const InputDecoration(hintText: 'مثال: اصنع فيديو عمودياً 9:16 بأسلوب سينمائي، مع حركة كاميرا بطيئة، عناوين عربية متحركة، كولاج صور، ومزامنة الحركة مع إيقاع الموسيقى...', hintStyle: TextStyle(color: Colors.white38, height: 1.6), contentPadding: EdgeInsets.all(16))),
        const SizedBox(height: 18),
        const Text('ملفات المشروع', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        OutlinedButton.icon(onPressed: _pickAssets, icon: const Icon(Icons.add_photo_alternate_outlined), label: const Text('إضافة صور / فيديو / موسيقى / شعار'), style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52))),
        if (_assets.isNotEmpty) ...[
          const SizedBox(height: 8),
          ..._assets.asMap().entries.map((e) => Card(child: ListTile(
            dense: true, leading: const Icon(Icons.attach_file, color: Color(0xFF8CCBFF)),
            title: Text(e.value.name, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(_size(e.value.size)),
            trailing: IconButton(onPressed: () => setState(() => _assets.removeAt(e.key)), icon: const Icon(Icons.close)),
          ))),
        ],
        const SizedBox(height: 18),
        Row(children: [
          Expanded(child: _dropdown('الأبعاد', _ratio, ['9:16','16:9','1:1','4:5'], (v) => setState(() => _ratio = v))),
          const SizedBox(width: 10),
          Expanded(child: _dropdown('الجودة', _quality, ['720p','1080p','4K'], (v) => setState(() => _quality = v))),
        ]),
        const SizedBox(height: 18),
        FilledButton.icon(onPressed: _openEditor, icon: const Icon(Icons.movie_edit), label: const Text('فتح محرر الفيديو', style: TextStyle(fontWeight: FontWeight.bold)), style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56))),
        const SizedBox(height: 10),
        const Text('ملاحظة: هذه نسخة واجهة ومحرر أولي. إنشاء الفيديو والتصدير الفعلي ومحركات الذكاء الاصطناعي ستُضاف تدريجياً.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.white54, height: 1.5)),
      ]),
    ),
  );

  Widget _dropdown(String label, String value, List<String> values, ValueChanged<String> onChanged) => DropdownButtonFormField<String>(
    value: value, decoration: InputDecoration(labelText: label),
    items: values.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
    onChanged: (v) { if (v != null) onChanged(v); },
  );
  String _size(int n) => n < 1024 ? '$n B' : n < 1048576 ? '${(n/1024).toStringAsFixed(1)} KB' : '${(n/1048576).toStringAsFixed(1)} MB';
}
