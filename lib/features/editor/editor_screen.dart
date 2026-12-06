import 'package:flutter/material.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key, required this.prompt, required this.assetNames, required this.aspectRatio, required this.quality});
  final String prompt;
  final List<String> assetNames;
  final String aspectRatio;
  final String quality;
  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  double _playhead = 0.18;
  bool _playing = false;
  int _selectedLayer = 0;
  late final List<_Layer> _layers;

  @override
  void initState() {
    super.initState();
    _layers = [
      _Layer('العنوان الرئيسي', Icons.title, const Color(0xFF8065D8)),
      _Layer('الشعار / Logo', Icons.verified, const Color(0xFF3F9CDE)),
      _Layer('الصورة أو الفيديو', Icons.image, const Color(0xFF299D83)),
      _Layer('الموسيقى / Audio', Icons.graphic_eq, const Color(0xFFB87937)),
    ];
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('محرر الفيديو', style: TextStyle(fontWeight: FontWeight.bold)), actions: [
        IconButton(onPressed: () => _notice('حفظ المشروع سيُفعّل مع نظام ملفات المشاريع.'), icon: const Icon(Icons.save_outlined), tooltip: 'حفظ'),
        IconButton(onPressed: () => _notice('التصدير الفعلي سيُضاف بعد دمج محرك الفيديو.'), icon: const Icon(Icons.file_upload_outlined), tooltip: 'تصدير'),
      ]),
      body: Column(children: [
        Expanded(flex: 5, child: _preview()),
        _transport(),
        Expanded(flex: 4, child: _timeline()),
        _bottomTools(),
      ]),
    ),
  );

  Widget _preview() => Container(
    width: double.infinity, margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
    decoration: BoxDecoration(color: const Color(0xFF05080F), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF263650))),
    child: Center(child: AspectRatio(aspectRatio: widget.aspectRatio == '16:9' ? 16/9 : widget.aspectRatio == '1:1' ? 1 : widget.aspectRatio == '4:5' ? 4/5 : 9/16,
      child: Container(margin: const EdgeInsets.all(12), decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF152A46), Color(0xFF101323), Color(0xFF291B3F)]),
      ), child: Stack(children: [
        const Positioned(top: 14, right: 14, child: Icon(Icons.auto_awesome, color: Color(0xFF8CCBFF))),
        Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.movie_creation_outlined, size: 42, color: Color(0xFF8CCBFF)),
          const SizedBox(height: 10),
          const Text('معاينة المشهد', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Text(widget.prompt.isEmpty ? 'أضف وصفاً من الشاشة السابقة لبدء بناء المشهد.' : widget.prompt, maxLines: 3, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: Colors.white70, height: 1.5))),
        ])),
        Positioned(bottom: 10, left: 10, child: Text('PREVIEW • ${widget.quality.toUpperCase()}', style: const TextStyle(fontSize: 9, color: Colors.white54))),
      ])),
    )),
  );

  Widget _transport() => Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), child: Row(children: [
    IconButton(onPressed: () => setState(() => _playhead = 0), icon: const Icon(Icons.skip_previous_rounded)),
    IconButton.filled(onPressed: () => setState(() => _playing = !_playing), icon: Icon(_playing ? Icons.pause_rounded : Icons.play_arrow_rounded)),
    IconButton(onPressed: () => setState(() => _playhead = 1), icon: const Icon(Icons.skip_next_rounded)),
    const Spacer(),
    Text('${(_playhead * 30).toStringAsFixed(1)}s / 30s', style: const TextStyle(color: Colors.white70, fontFeatures: [])),
  ]));

  Widget _timeline() => Container(
    margin: const EdgeInsets.fromLTRB(12, 4, 12, 8), padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: const Color(0xFF111A29), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFF293A54))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const Expanded(child: Text('الخط الزمني / TIMELINE', style: TextStyle(fontWeight: FontWeight.bold))), Text('${widget.quality} • ${widget.aspectRatio}', style: const TextStyle(fontSize: 10, color: Colors.white54))]),
      Slider(value: _playhead, onChanged: (v) => setState(() => _playhead = v)),
      const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('00:00', style: TextStyle(fontSize: 9, color: Colors.white54)), Text('00:10', style: TextStyle(fontSize: 9, color: Colors.white54)), Text('00:20', style: TextStyle(fontSize: 9, color: Colors.white54)), Text('00:30', style: TextStyle(fontSize: 9, color: Colors.white54))]),
      const SizedBox(height: 6),
      Expanded(child: ListView.separated(itemCount: _layers.length, separatorBuilder: (_, __) => const SizedBox(height: 6), itemBuilder: (context, index) {
        final layer = _layers[index]; final selected = index == _selectedLayer;
        return InkWell(onTap: () => setState(() => _selectedLayer = index), borderRadius: BorderRadius.circular(10), child: Container(
          height: 42, padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(color: selected ? const Color(0xFF263B59) : const Color(0xFF192538), borderRadius: BorderRadius.circular(10), border: Border.all(color: selected ? const Color(0xFF75BDFF) : Colors.transparent)),
          child: Row(children: [Icon(layer.icon, size: 17, color: layer.color), const SizedBox(width: 8), SizedBox(width: 95, child: Text(layer.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10))), const SizedBox(width: 8), Expanded(child: Container(height: 20, decoration: BoxDecoration(color: layer.color.withOpacity(.28), borderRadius: BorderRadius.circular(5), border: Border.all(color: layer.color.withOpacity(.75))), child: Align(alignment: Alignment.centerRight, child: Container(width: 5, decoration: BoxDecoration(color: layer.color, borderRadius: BorderRadius.circular(5))))))]),
        ));
      })),
    ]),
  );

  Widget _bottomTools() => SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(10, 0, 10, 8), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
    _tool(Icons.text_fields, 'نص', () => _notice('أداة النص المتحرك قيد التطوير.')),
    _tool(Icons.layers, 'طبقات', () => _notice('اختر طبقة من الخط الزمني لتحديدها.')),
    _tool(Icons.auto_awesome, 'AI', () => _notice('مساعد الذكاء الاصطناعي سيُربط في مرحلة لاحقة.')),
    _tool(Icons.graphic_eq, 'صوت', () => _notice('تحليل الإيقاع الصوتي سيُضاف لاحقاً.')),
    _tool(Icons.tune, 'تعديل', () => _notice('أدوات الخصائص والتحريك قيد التطوير.')),
  ])));

  Widget _tool(IconData icon, String label, VoidCallback onTap) => InkWell(onTap: onTap, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 21, color: const Color(0xFF8CCBFF)), const SizedBox(height: 3), Text(label, style: const TextStyle(fontSize: 10))])));
  void _notice(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

class _Layer {
  const _Layer(this.name, this.icon, this.color);
  final String name; final IconData icon; final Color color;
}
