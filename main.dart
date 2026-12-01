import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

const bg = Color(0xFF070B14);
const card = Color(0xFF111A2A);
const blue = Color(0xFF168BFF);
const cyan = Color(0xFF55D7FF);

void main() => runApp(const BorutoApp());

class BorutoApp extends StatelessWidget {
  const BorutoApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'BORUTO APK SAMP',
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: blue, secondary: cyan),
      fontFamily: 'Roboto',
    ),
    home: const LauncherPage(),
  );
}

class LauncherPage extends StatefulWidget {
  const LauncherPage({super.key});
  @override
  State<LauncherPage> createState() => _LauncherPageState();
}

class _LauncherPageState extends State<LauncherPage> {
  final ip = TextEditingController();
  final port = TextEditingController(text: '7777');
  String status = 'Masukkan IP server Indonesia RP untuk mulai bermain.';
  bool busy = false;

  @override
  void initState() {
    super.initState();
    loadSaved();
  }

  Future<void> loadSaved() async {
    final prefs = await SharedPreferences.getInstance();
    ip.text = prefs.getString('server_ip') ?? '';
    port.text = prefs.getString('server_port') ?? '7777';
    if (mounted) setState(() {});
  }

  Future<void> connect() async {
    final host = ip.text.trim();
    final p = int.tryParse(port.text.trim());
    if (host.isEmpty || p == null || p < 1 || p > 65535) {
      setState(() => status = 'IP server dan port belum benar. Periksa lagi ya.');
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('server_ip', host);
    await prefs.setString('server_port', '$p');
    setState(() { busy = true; status = 'Mencoba membuka klien SA-MP Mobile...'; });
    try {
      final ok = await launchUrl(
        Uri(scheme: 'samp', host: host, port: p),
        mode: LaunchMode.externalApplication,
      );
      if (mounted) setState(() => status = ok
        ? 'Permintaan membuka SA-MP sudah dikirim. Jika tidak terbuka, klien mungkin memakai format link lain.'
        : 'Klien tidak menerima link samp://. Pastikan SA-MP Mobile sudah terpasang.');
    } catch (_) {
      if (mounted) setState(() => status = 'Tidak bisa membuka klien. Pastikan SA-MP Mobile terpasang.');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  InputDecoration field(String label, String hint, IconData icon) => InputDecoration(
    labelText: label,
    hintText: hint,
    prefixIcon: Icon(icon, color: cyan),
    filled: true,
    fillColor: const Color(0xFF0A1220),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.white.withOpacity(.08))),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: blue, width: 1.4)),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
        children: [
          Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                gradient: const LinearGradient(colors: [blue, Color(0xFF0753B8)]),
                boxShadow: [BoxShadow(color: blue.withOpacity(.3), blurRadius: 16)],
              ),
              child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 29),
            ),
            const SizedBox(width: 11),
            const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('BORUTO APK', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
              Text('SAN ANDREAS MULTIPLAYER', style: TextStyle(fontSize: 9, color: cyan, letterSpacing: 1.7, fontWeight: FontWeight.bold)),
            ]),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(color: const Color(0xFF102A25), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF1F8B67))),
              child: const Row(children: [
                Icon(Icons.circle, color: Color(0xFF31D69A), size: 7),
                SizedBox(width: 6),
                Text('MOBILE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
              ]),
            ),
          ]),
          const SizedBox(height: 22),
          Container(
            height: 205,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(23),
              border: Border.all(color: blue.withOpacity(.5)),
              gradient: const LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF164C83), Color(0xFF10233F), Color(0xFF090F1C)],
              ),
            ),
            child: Stack(children: [
              Positioned(right: -28, top: -35, child: Icon(Icons.location_city_rounded, size: 210, color: Colors.white.withOpacity(.07))),
              Positioned(right: 22, bottom: -15, child: Icon(Icons.directions_car_filled_rounded, size: 128, color: cyan.withOpacity(.20))),
              Positioned(left: 18, top: 17, child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(color: Colors.black.withOpacity(.25), borderRadius: BorderRadius.circular(6)),
                child: const Text('ROLEPLAY • INDONESIA', style: TextStyle(fontSize: 9, color: cyan, letterSpacing: 1.5, fontWeight: FontWeight.bold)),
              )),
              const Positioned(left: 19, top: 58, child: Text('YOUR CITY.\nYOUR STORY.', style: TextStyle(fontSize: 29, height: 1.05, fontWeight: FontWeight.w900, letterSpacing: .5))),
              Positioned(left: 20, bottom: 18, child: Text('CONNECT • PLAY • ROLEPLAY', style: TextStyle(fontSize: 9, color: Colors.white.withOpacity(.72), letterSpacing: 1.8, fontWeight: FontWeight.bold))),
              Positioned(right: 17, top: 18, child: Icon(Icons.bolt, color: cyan.withOpacity(.9), size: 25)),
            ]),
          ),
          const SizedBox(height: 22),
          Row(children: [
            const Text('SERVER SELECT', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4, fontSize: 13)),
            const Spacer(),
            Text('CUSTOM ADDRESS', style: TextStyle(color: Colors.white.withOpacity(.42), fontSize: 9, letterSpacing: 1.1)),
          ]),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withOpacity(.07))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(width: 37, height: 37, decoration: BoxDecoration(color: blue.withOpacity(.16), borderRadius: BorderRadius.circular(11)), child: const Icon(Icons.public, color: cyan)),
                const SizedBox(width: 10),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('INDONESIA ROLEPLAY', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
                  SizedBox(height: 3),
                  Text('SA-MP MOBILE SERVER', style: TextStyle(color: Colors.white54, fontSize: 9, letterSpacing: 1.1)),
                ])),
                const Icon(Icons.wifi_tethering_rounded, color: Color(0xFF36D69B), size: 20),
              ]),
              const SizedBox(height: 16),
              TextField(controller: ip, keyboardType: TextInputType.url, style: const TextStyle(fontSize: 13), decoration: field('IP / HOST SERVER', 'contoh: serverkamu.com', Icons.dns_rounded)),
              const SizedBox(height: 11),
              TextField(controller: port, keyboardType: TextInputType.number, style: const TextStyle(fontSize: 13), decoration: field('PORT', '7777', Icons.settings_ethernet_rounded)),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity, height: 53,
                child: FilledButton(
                  onPressed: busy ? null : connect,
                  style: FilledButton.styleFrom(
                    backgroundColor: blue, foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 5, shadowColor: blue.withOpacity(.35),
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(busy ? Icons.hourglass_top : Icons.play_arrow_rounded, size: 25),
                    const SizedBox(width: 8),
                    Text(busy ? 'CONNECTING...' : 'PLAY NOW', style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                  ]),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(color: const Color(0xFF101B2B), borderRadius: BorderRadius.circular(13)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.info_outline_rounded, color: cyan, size: 19),
              const SizedBox(width: 9),
              Expanded(child: Text(status, style: const TextStyle(fontSize: 11, color: Colors.white70, height: 1.45))),
            ]),
          ),
          const SizedBox(height: 22),
          const Text('QUICK INFO', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.3, fontSize: 12)),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _infoTile(Icons.phone_android, 'PLATFORM', 'Android')),
            const SizedBox(width: 9),
            Expanded(child: _infoTile(Icons.gamepad_rounded, 'CLIENT', 'SA-MP Mobile')),
          ]),
          const SizedBox(height: 18),
          Center(child: Text('BORUTO APK SAMP  •  COMMUNITY LAUNCHER', style: TextStyle(color: Colors.white.withOpacity(.32), fontSize: 8, letterSpacing: 1.1))),
          const SizedBox(height: 8),
          Center(child: Text('Launcher ini bukan game client dan tidak menyertakan file GTA/SA-MP.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(.35), fontSize: 9))),
        ],
      ),
    ),
  );

  Widget _infoTile(IconData icon, String title, String value) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white.withOpacity(.06))),
    child: Row(children: [
      Icon(icon, color: cyan, size: 19),
      const SizedBox(width: 8),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 8, color: Colors.white.withOpacity(.45), letterSpacing: 1)),
        const SizedBox(height: 3),
        Text(value, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ])),
    ]),
  );
}
