import 'package:flutter/material.dart';

void main() => runApp(const ReallyVisualsUltimate());

const lime = Color(0xFF9BFF72);
const bg = Color(0xFF071A12);
const panel = Color(0xFF10291D);

class ReallyVisualsUltimate extends StatelessWidget {
  const ReallyVisualsUltimate({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Really Visuals Ultimate',
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: lime, surface: panel),
      appBarTheme: const AppBarTheme(backgroundColor: bg, foregroundColor: lime),
      sliderTheme: const SliderThemeData(activeTrackColor: lime, thumbColor: lime),
    ),
    home: const LauncherHome(),
  );
}

class LauncherHome extends StatefulWidget {
  const LauncherHome({super.key});
  @override
  State<LauncherHome> createState() => _LauncherHomeState();
}

class _LauncherHomeState extends State<LauncherHome> {
  double memory = 2.3;
  double distance = 6;
  String profile = 'Balanced';
  String version = '1.21.4';
  bool shaders = true;
  bool shadows = true;
  bool water = true;
  String status = 'Launcher interface preview — game engine not connected yet';

  void notice(String message) => setState(() => status = message);

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('REALLY VISUALS ULTIMATE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.1)), actions: [
      IconButton(tooltip: 'About', onPressed: () => showAboutDialog(context: context, applicationName: 'Really Visuals Ultimate', applicationVersion: '0.1.0'), icon: const Icon(Icons.info_outline)),
    ]),
    body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760), child: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(24), border: Border.all(color: lime.withOpacity(.22))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('MINECRAFT JAVA', style: TextStyle(color: Colors.white70, letterSpacing: 2)),
        const SizedBox(height: 8),
        Text(version, style: const TextStyle(fontSize: 44, fontWeight: FontWeight.w900)),
        const Text('Fabric profile  •  Visual performance edition', style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 20),
        FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: lime, foregroundColor: bg, minimumSize: const Size.fromHeight(58)), onPressed: () => notice('Next milestone: connect the platform-specific Minecraft installation and launch engine.'), icon: const Icon(Icons.download), label: const Text('INSTALL / CONFIGURE', style: TextStyle(fontWeight: FontWeight.bold))),
        const SizedBox(height: 10),
        OutlinedButton.icon(style: OutlinedButton.styleFrom(foregroundColor: lime, minimumSize: const Size.fromHeight(56), side: const BorderSide(color: lime)), onPressed: () => notice('Game launch is not available until the Java runtime, game files and account flow are integrated.'), icon: const Icon(Icons.play_arrow), label: const Text('PLAY', style: TextStyle(fontWeight: FontWeight.bold))),
      ])),
      const SizedBox(height: 18),
      const Text('QUICK SETTINGS', style: TextStyle(color: lime, fontSize: 18, fontWeight: FontWeight.w900)),
      const SizedBox(height: 10),
      _panel('Memory allocation', '${memory.toStringAsFixed(1)} GB', Slider(value: memory, min: 1, max: 6, divisions: 10, onChanged: (v) => setState(() => memory = v))),
      _panel('Render distance', '${distance.round()} chunks', Slider(value: distance, min: 2, max: 16, divisions: 7, onChanged: (v) => setState(() => distance = v))),
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('GRAPHICS PROFILE', style: TextStyle(color: lime, fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, children: ['Performance', 'Balanced', 'Ultra'].map((p) => ChoiceChip(label: Text(p), selected: profile == p, selectedColor: lime, onSelected: (_) => setState(() => profile = p))).toList()),
        const Divider(height: 24),
        SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Shaders'), value: shaders, activeColor: lime, onChanged: (v) => setState(() => shaders = v)),
        SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Dynamic shadows'), value: shadows, activeColor: lime, onChanged: (v) => setState(() => shadows = v)),
        SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Enhanced water'), value: water, activeColor: lime, onChanged: (v) => setState(() => water = v)),
      ])),
      const SizedBox(height: 14),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFF182B24), borderRadius: BorderRadius.circular(14)), child: Text(status, style: const TextStyle(color: Colors.white70))),
      const SizedBox(height: 12),
      const Text('Android and Windows share the interface and settings model. The actual Minecraft runtime, authentication, mod loader and shader compatibility are separate integration milestones.', style: TextStyle(color: Colors.white54, fontSize: 12)),
    ]))),
  );

  Widget _panel(String title, String value, Widget control) => Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.fromLTRB(16, 12, 16, 8), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)), child: Column(children: [Row(children: [Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold))), Text(value, style: const TextStyle(color: lime, fontWeight: FontWeight.bold))]), control]));
}
