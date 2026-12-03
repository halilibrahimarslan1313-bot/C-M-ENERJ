import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wifi_scan/wifi_scan.dart';
import 'package:wifi_iot/wifi_iot.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const CimEnerjiRealApp());
}

class CimEnerjiRealApp extends StatelessWidget {
  const CimEnerjiRealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CİM ENERJİ - Aslan Kontrol',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF060911),
      ),
      home: const RobotSahaEkrani(),
    );
  }
}

// GERÇEKÇİ 3D GÖLGELENDİRMELİ ALTIN ASLAN BAŞI ARMASI
class GercekciAslanPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Dış Yele Katmanı (Koyu Bronz - Altın Derinlik)
    final outerManeShader = const RadialGradient(
      center: Alignment(-0.2, -0.3),
      radius: 0.9,
      colors: [Color(0xFFFDE047), Color(0xFFD97706), Color(0xFF78350F), Color(0xFF451A03)],
    ).createShader(Rect.fromLTWH(0, 0, w, h));

    final outerMane = Path()
      ..moveTo(w * 0.50, h * 0.02)
      ..lineTo(w * 0.66, h * 0.08)
      ..lineTo(w * 0.82, h * 0.06)
      ..lineTo(w * 0.92, h * 0.24)
      ..lineTo(w * 0.98, h * 0.44)
      ..lineTo(w * 0.90, h * 0.66)
      ..lineTo(w * 0.78, h * 0.84)
      ..lineTo(w * 0.62, h * 0.95)
      ..lineTo(w * 0.50, h * 0.99)
      ..lineTo(w * 0.38, h * 0.95)
      ..lineTo(w * 0.22, h * 0.84)
      ..lineTo(w * 0.10, h * 0.66)
      ..lineTo(w * 0.02, h * 0.44)
      ..lineTo(w * 0.08, h * 0.24)
      ..lineTo(w * 0.18, h * 0.06)
      ..lineTo(w * 0.34, h * 0.08)
      ..close();

    canvas.drawShadow(outerMane, Colors.amber.withOpacity(0.5), 6, true);
    canvas.drawPath(outerMane, Paint()..shader = outerManeShader);

    // 2. İç Yele Hacim Katmanı (Parlak Altın Işık)
    final innerManeShader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFFEF9C3), Color(0xFFF59E0B), Color(0xFF92400E)],
    ).createShader(Rect.fromLTWH(w * 0.12, h * 0.12, w * 0.76, h * 0.78));

    final innerMane = Path()
      ..moveTo(w * 0.50, h * 0.10)
      ..lineTo(w * 0.74, h * 0.18)
      ..lineTo(w * 0.86, h * 0.40)
      ..lineTo(w * 0.78, h * 0.68)
      ..lineTo(w * 0.50, h * 0.89)
      ..lineTo(w * 0.22, h * 0.68)
      ..lineTo(w * 0.14, h * 0.40)
      ..lineTo(w * 0.26, h * 0.18)
      ..close();

    canvas.drawPath(innerMane, Paint()..shader = innerManeShader);

    // 3. Yüz Kalkanı (Koyu Çelik-Siyah Kontrast Zemin)
    final faceBase = Path()
      ..moveTo(w * 0.50, h * 0.18)
      ..lineTo(w * 0.69, h * 0.26)
      ..lineTo(w * 0.75, h * 0.46)
      ..lineTo(w * 0.67, h * 0.67)
      ..lineTo(w * 0.50, h * 0.80)
      ..lineTo(w * 0.33, h * 0.67)
      ..lineTo(w * 0.25, h * 0.46)
      ..lineTo(w * 0.31, h * 0.26)
      ..close();

    canvas.drawPath(faceBase, Paint()..color = const Color(0xFF0F172A));
    canvas.drawPath(
      faceBase,
      Paint()
        ..color = const Color(0xFFFBBF24)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // 4. Alın ve Kaş Kemeri (3D Işık Vurgusu)
    final browHighlight = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFEF08A), Color(0xFFD97706)],
      ).createShader(Rect.fromLTWH(w * 0.25, h * 0.25, w * 0.50, h * 0.25))
      ..style = PaintingStyle.fill;

    final leftBrow = Path()
      ..moveTo(w * 0.28, h * 0.36)
      ..lineTo(w * 0.46, h * 0.42)
      ..lineTo(w * 0.44, h * 0.33)
      ..lineTo(w * 0.32, h * 0.30)
      ..close();
    final rightBrow = Path()
      ..moveTo(w * 0.72, h * 0.36)
      ..lineTo(w * 0.54, h * 0.42)
      ..lineTo(w * 0.56, h * 0.33)
      ..lineTo(w * 0.68, h * 0.30)
      ..close();
    canvas.drawPath(leftBrow, browHighlight);
    canvas.drawPath(rightBrow, browHighlight);

    // 5. Keskin Aslan Gözleri (Parlayan Kehribar)
    final eyePaint = Paint()..color = const Color(0xFFFEF08A);
    final leftEye = Path()
      ..moveTo(w * 0.30, h * 0.41)
      ..lineTo(w * 0.44, h * 0.45)
      ..lineTo(w * 0.35, h * 0.48)
      ..close();
    final rightEye = Path()
      ..moveTo(w * 0.70, h * 0.41)
      ..lineTo(w * 0.56, h * 0.45)
      ..lineTo(w * 0.65, h * 0.48)
      ..close();
    canvas.drawPath(leftEye, eyePaint);
    canvas.drawPath(rightEye, eyePaint);

    // 6. Burun Sırtı ve Burun Ucu
    final noseBridge = Path()
      ..moveTo(w * 0.46, h * 0.43)
      ..lineTo(w * 0.54, h * 0.43)
      ..lineTo(w * 0.56, h * 0.58)
      ..lineTo(w * 0.44, h * 0.58)
      ..close();
    canvas.drawPath(
      noseBridge,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFB45309), Color(0xFFFDE047), Color(0xFFB45309)],
        ).createShader(Rect.fromLTWH(w * 0.44, h * 0.43, w * 0.12, h * 0.15)),
    );

    final noseTip = Path()
      ..moveTo(w * 0.43, h * 0.58)
      ..lineTo(w * 0.57, h * 0.58)
      ..lineTo(w * 0.50, h * 0.65)
      ..close();
    canvas.drawPath(noseTip, Paint()..color = const Color(0xFFF59E0B));

    // 7. Çene ve Bıyık Hattı
    final jawLine = Path()
      ..moveTo(w * 0.50, h * 0.65)
      ..lineTo(w * 0.50, h * 0.72)
      ..moveTo(w * 0.37, h * 0.73)
      ..quadraticBezierTo(w * 0.50, h * 0.68, w * 0.63, h * 0.73)
      ..moveTo(w * 0.42, h * 0.77)
      ..lineTo(w * 0.58, h * 0.77);
    canvas.drawPath(
      jawLine,
      Paint()
        ..color = const Color(0xFFFDE047)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class RobotSahaEkrani extends StatefulWidget {
  const RobotSahaEkrani({super.key});

  @override
  State<RobotSahaEkrani> createState() => _RobotSahaEkraniState();
}

class _RobotSahaEkraniState extends State<RobotSahaEkrani> {
  WebSocketChannel? _channel;
  bool _espBagli = false;
  String _bagliAgAdi = "Bağlı Değil";
  bool _kontrolSayfasiAcik = false;

  // Wi-Fi Tarama Değişkenleri
  List<WiFiAccessPoint> _bulunanAglar = [];
  bool _taramaYapiliyor = false;
  String _taramaMesaji = "";

  // YALNIZCA ESP32'DEN GELEN GERÇEK VERİLER (Başlangıçta hepsi kapalı / sıfır)
  int _gercekPil = 0;
  bool _espAktif = false;
  bool _btsSolAktif = false;
  bool _btsSagAktif = false;
  bool _fircaSuAktif = false;
  bool _onLazerTetiklendi = false;
  bool _arkaLazerTetiklendi = false;
  String _espSurusModu = "DUR";
  String _espHizKademesi = "ORTA";

  // Süre ve Alarm Zamanlayıcıları
  int _calismaSaniyesi = 0;
  Timer? _saatTimer;
  Timer? _lazerBuzzerTimer;
  String _durumCubugu = "Sistem Kapalı — ESP32 Wi-Fi bağlantısı bekleniyor";

  @override
  void initState() {
    super.initState();
    _saatTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _espBagli) {
        setState(() => _calismaSaniyesi++);
      }
    });
  }

  @override
  void dispose() {
    _saatTimer?.cancel();
    _lazerBuzzerTimer?.cancel();
    _channel?.sink.close();
    super.dispose();
  }

  // "TÜÜ TÜÜ TÜÜ" SESLİ VE TİTREŞİMLİ LAZER UYARISI
  Future<void> _tuuTuuTuuUyarisiCal() async {
    for (int i = 0; i < 3; i++) {
      if (!_onLazerTetiklendi && !_arkaLazerTetiklendi) break;
      await SystemSound.play(SystemSoundType.alert);
      await HapticFeedback.heavyImpact();
      await Future.delayed(const Duration(milliseconds: 260));
    }
  }

  void _gercekLazerDurumuGuncelle(bool onLazer, bool arkaLazer) {
    final alarmAktif = onLazer || arkaLazer;
    final oncekiAlarm = _onLazerTetiklendi || _arkaLazerTetiklendi;

    setState(() {
      _onLazerTetiklendi = onLazer;
      _arkaLazerTetiklendi = arkaLazer;
    });

    if (alarmAktif && !oncekiAlarm) {
      _tuuTuuTuuUyarisiCal();
      _lazerBuzzerTimer?.cancel();
      _lazerBuzzerTimer = Timer.periodic(const Duration(milliseconds: 1500), (_) {
        if (_onLazerTetiklendi || _arkaLazerTetiklendi) {
          _tuuTuuTuuUyarisiCal();
        } else {
          _lazerBuzzerTimer?.cancel();
        }
      });
    } else if (!alarmAktif) {
      _lazerBuzzerTimer?.cancel();
    }
  }

  // GERÇEK WI-FI AĞLARINI TARA
  Future<void> _wifiAglariniTara(StateSetter? modalUpdate) async {
    setState(() {
      _taramaYapiliyor = true;
      _bulunanAglar = [];
      _taramaMesaji = "Etraftaki Wi-Fi sinyalleri taranıyor...";
    });
    modalUpdate?.call(() {});

    final izin = await WiFiScan.instance.canStartScan(askPermissions: true);
    if (izin != CanStartScan.yes) {
      setState(() {
        _taramaYapiliyor = false;
        _taramaMesaji = "Lütfen telefonun Konum (GPS) ve Wi-Fi iznini açın.";
      });
      modalUpdate?.call(() {});
      return;
    }

    await WiFiScan.instance.startScan();
    await Future.delayed(const Duration(seconds: 3));

    final sonucIzni = await WiFiScan.instance.canGetScannedResults(askPermissions: true);
    if (sonucIzni == CanGetScannedResults.yes) {
      final liste = await WiFiScan.instance.getScannedResults();
      final temiz = liste.where((e) => e.ssid.trim().isNotEmpty).toList()
        ..sort((a, b) => b.level.compareTo(a.level));

      setState(() {
        _bulunanAglar = temiz;
        _taramaYapiliyor = false;
        _taramaMesaji = temiz.isEmpty ? "Etrafta Wi-Fi ağı bulunamadı." : "${temiz.length} ağ bulundu.";
      });
    } else {
      setState(() {
        _taramaYapiliyor = false;
        _taramaMesaji = "Wi-Fi sonuçları okunamadı.";
      });
    }
    modalUpdate?.call(() {});
  }

  Future<void> _esp32AgaBaglan(WiFiAccessPoint ap) async {
    String sifre = "";
    if (ap.capabilities.contains("WPA") || ap.capabilities.contains("WEP")) {
      final girilen = await _sifrePenceresi(ap.ssid);
      if (girilen == null) return;
      sifre = girilen;
    }

    if (!mounted) return;
    Navigator.pop(context);
    setState(() => _durumCubugu = "${ap.ssid} ağına bağlanılıyor...");

    final wifiOk = await WiFiForIoTPlugin.connect(
      ap.ssid,
      password: sifre.isEmpty ? null : sifre,
      security: sifre.isEmpty ? NetworkSecurity.NONE : NetworkSecurity.WPA,
      joinOnce: true,
    );

    if (!wifiOk) {
      _tumVerileriSifirla("${ap.ssid} ağına bağlanılamadı.");
      return;
    }

    await WiFiForIoTPlugin.forceWifiUsage(true);

    try {
      _channel?.sink.close();
      final soket = WebSocketChannel.connect(Uri.parse('ws://192.168.4.1:81'));
      await soket.ready.timeout(const Duration(seconds: 4));

      setState(() {
        _channel = soket;
        _espBagli = true;
        _espAktif = true;
        _bagliAgAdi = ap.ssid;
        _calismaSaniyesi = 0;
        _durumCubugu = "ESP32 Bağlandı (${ap.ssid}) — Canlı telemetri akıyor";
      });

      soket.sink.add("DURUM_SOR");

      // SADECE ESP32'DEN GELEN GERÇEK VERİLERİ İŞLE
      soket.stream.listen(
        (hamVeri) {
          try {
            final veri = jsonDecode(hamVeri);
            setState(() {
              if (veri.containsKey('pil')) _gercekPil = (veri['pil'] as num).toInt();
              if (veri.containsKey('esp')) _espAktif = veri['esp'] == true;
              if (veri.containsKey('bts_sol')) _btsSolAktif = veri['bts_sol'] == true;
              if (veri.containsKey('bts_sag')) _btsSagAktif = veri['bts_sag'] == true;
              if (veri.containsKey('firca_su')) _fircaSuAktif = veri['firca_su'] == true;
              if (veri.containsKey('mod')) _espSurusModu = veri['mod'].toString();
              if (veri.containsKey('hiz')) _espHizKademesi = veri['hiz'].toString();
            });

            if (veri.containsKey('on_lazer') || veri.containsKey('arka_lazer')) {
              _gercekLazerDurumuGuncelle(
                veri['on_lazer'] == true,
                veri['arka_lazer'] == true,
              );
            }
          } catch (_) {
            setState(() => _durumCubugu = "ESP32 Ham Veri: $hamVeri");
          }
        },
        onDone: () => _tumVerileriSifirla("ESP32 bağlantısı kapandı"),
        onError: (_) => _tumVerileriSifirla("ESP32 bağlantı hatası"),
      );
    } catch (_) {
      _tumVerileriSifirla("${ap.ssid} ağına bağlanıldı fakat ESP32 yanıt vermiyor!");
    }
  }

  void _tumVerileriSifirla(String sebep) {
    if (!mounted) return;
    _lazerBuzzerTimer?.cancel();
    setState(() {
      _espBagli = false;
      _bagliAgAdi = "Bağlı Değil";
      _gercekPil = 0;
      _espAktif = false;
      _btsSolAktif = false;
      _btsSagAktif = false;
      _fircaSuAktif = false;
      _onLazerTetiklendi = false;
      _arkaLazerTetiklendi = false;
      _espSurusModu = "DUR";
      _durumCubugu = sebep;
    });
  }

  Future<String?> _sifrePenceresi(String ssid) async {
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF111827),
        title: Text("$ssid Şifresi", style: const TextStyle(fontSize: 16)),
        content: TextField(
          controller: ctrl,
          obscureText: true,
          decoration: const InputDecoration(hintText: "Wi-Fi şifresini girin"),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, null), child: const Text("İptal")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
            onPressed: () => Navigator.pop(ctx, ctrl.text),
            child: const Text("Bağlan"),
          ),
        ],
      ),
    );
  }

  // SADECE ESP32 BAĞLIYSA KOMUT YOLLAR — KENDİ KENDİNE EKRAN DURUMUNU DEĞİŞTİRMEZ
  void _komutYolla(String komut) {
    if (!_espBagli || _channel == null) {
      HapticFeedback.vibrate();
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("ESP32 bağlı değil! '$komut' emri gönderilemedi. Önce Wi-Fi'ye bağlanın."),
          backgroundColor: const Color(0xFF991B1B),
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _durumCubugu = "HATA: ESP32 bağlı değil ($komut engellendi)");
      return;
    }

    try {
      _channel!.sink.add(komut);
      setState(() => _durumCubugu = "ESP32'ye gönderildi ➔ $komut");
    } catch (_) {
      _tumVerileriSifirla("Komut gönderilirken bağlantı koptu");
    }
  }

  void _ortakSurusEmri(String hedefMod) {
    if (_espSurusModu == hedefMod) {
      _komutYolla("DUR");
    } else {
      _komutYolla(hedefMod);
    }
  }

  void _wifiTaramaDialogAc() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          if (!_taramaYapiliyor && _bulunanAglar.isEmpty && _taramaMesaji.isEmpty) {
            Future.microtask(() => _wifiAglariniTara(setModalState));
          }

          return AlertDialog(
            backgroundColor: const Color(0xFF0F172A),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("ESP32 Wi-Fi Seçimi", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.greenAccent),
                  onPressed: _taramaYapiliyor ? null : () => _wifiAglariniTara(setModalState),
                ),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              height: 270,
              child: _taramaYapiliyor
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(color: Colors.amber),
                        const SizedBox(height: 12),
                        Text(_taramaMesaji, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
                      ],
                    )
                  : _bulunanAglar.isEmpty
                      ? Center(child: Text(_taramaMesaji, textAlign: TextAlign.center))
                      : ListView.separated(
                          itemCount: _bulunanAglar.length,
                          separatorBuilder: (_, __) => const Divider(color: Colors.white12, height: 1),
                          itemBuilder: (_, i) {
                            final ap = _bulunanAglar[i];
                            return ListTile(
                              leading: const Icon(Icons.wifi, color: Colors.amber),
                              title: Text(ap.ssid, style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text("Sinyal: ${ap.level} dBm"),
                              onTap: () => _esp32AgaBaglan(ap),
                            );
                          },
                        ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Column(
            children: [
              // ÜST BAŞLIK: CİM ENERJİ + GERÇEKÇİ ASLAN ARMASI + BAĞLAN & KONTROL
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.amber.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "CİM ENERJİ",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 1),
                        ),
                        const SizedBox(width: 10),
                        CustomPaint(size: const Size(44, 44), painter: GercekciAslanPainter()),
                        const SizedBox(width: 8),
                        const Text(
                          '"Aslan"',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFFFBBF24)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.wifi, size: 17),
                            label: Text(_espBagli ? "Bağlı" : "Bağlan",
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _espBagli ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                              foregroundColor: Colors.white,
                              side: BorderSide(color: _espBagli ? Colors.greenAccent : Colors.amber, width: 1.5),
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () {
                              _taramaMesaji = "";
                              _wifiTaramaDialogAc();
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: Icon(_kontrolSayfasiAcik ? Icons.dashboard_rounded : Icons.gamepad_rounded, size: 17),
                            label: Text(_kontrolSayfasiAcik ? "Ana Ekran" : "Kontrol",
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _kontrolSayfasiAcik ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                              foregroundColor: Colors.white,
                              side: BorderSide(
                                  color: _kontrolSayfasiAcik ? Colors.greenAccent : Colors.white24, width: 1.5),
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () => setState(() => _kontrolSayfasiAcik = !_kontrolSayfasiAcik),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // TELEMETRİ KUTULARI (Yalnızca ESP32 bağlıyken gerçek değer gösterir)
              Row(
                children: [
                  Expanded(
                    child: _telemetriKutu(
                      "Pil Seviyesi",
                      _espBagli ? "%$_gercekPil" : "Veri Yok",
                      Icons.battery_charging_full,
                      _espBagli ? Colors.greenAccent : Colors.white38,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _telemetriKutu(
                      "Çalışma Süresi",
                      "${(_calismaSaniyesi ~/ 60).toString().padLeft(2, '0')}:${(_calismaSaniyesi % 60).toString().padLeft(2, '0')}",
                      Icons.timer_outlined,
                      _espBagli ? Colors.greenAccent : Colors.white38,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // SAYFA İÇERİĞİ
              Expanded(child: _kontrolSayfasiAcik ? _kontrolSayfasiWidget() : _anaDurumSayfasiWidget()),

              const SizedBox(height: 6),
              // ALT DURUM ÇUBUĞU
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _espBagli ? Colors.greenAccent.withOpacity(0.4) : Colors.redAccent.withOpacity(0.4)),
                ),
                child: Text(
                  "Ağ: $_bagliAgAdi  |  $_durumCubugu",
                  style: TextStyle(fontSize: 11, color: _espBagli ? Colors.greenAccent : Colors.redAccent),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _telemetriKutu(String baslik, String deger, IconData ikon, Color renk) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Icon(ikon, color: renk, size: 26),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(baslik, style: const TextStyle(fontSize: 11, color: Colors.white60, fontWeight: FontWeight.bold)),
              Text(deger, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
            ],
          ),
        ],
      ),
    );
  }

  // 1. SAYFA: GERÇEK ESP32 DURUM EKRANI
  Widget _anaDurumSayfasiWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Robot Anlık Durum",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.amber),
                  ),
                  Text(
                    _espBagli ? "CANLI VERİ" : "BAĞLANTI YOK",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: _espBagli ? Colors.greenAccent : Colors.redAccent,
                    ),
                  ),
                ],
              ),
              const Divider(color: Colors.white12, height: 14),
              _durumSatiri("ESP32", _espAktif),
              const SizedBox(height: 7),
              _durumSatiri("BTS Sol Motor", _btsSolAktif),
              const SizedBox(height: 7),
              _durumSatiri("BTS Sağ Motor", _btsSagAktif),
              const SizedBox(height: 7),
              _durumSatiri("Fırça ve Su Sistemi", _fircaSuAktif),
            ],
          ),
        ),

        // FIRÇA VE SU ÇALIŞTIR / DURDUR (ESP32 onaylamadan asla yeşil yanmaz!)
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _fircaSuAktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                  foregroundColor: _espBagli ? Colors.white : Colors.white38,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  side: BorderSide(
                    color: _fircaSuAktif ? Colors.greenAccent : Colors.white24,
                    width: _fircaSuAktif ? 2 : 1,
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutYolla("FIRCA_SU_BASLAT"),
                child: Text(
                  _fircaSuAktif ? "Fırça ve Su\n(ESP32: ÇALIŞIYOR)" : "Fırça ve Su\nÇalıştır",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E293B),
                  foregroundColor: _espBagli ? Colors.white : Colors.white38,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  side: BorderSide(color: Colors.redAccent.withOpacity(0.5)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutYolla("FIRCA_SU_DURDUR"),
                child: const Text(
                  "Fırça ve Su\nDurdur",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                ),
              ),
            ),
          ],
        ),

        // ÖN LAZER & ARKA LAZER (Yalnızca ESP32'den gelen sensör verisiyle kırmızı olur ve Tüü Tüü Tüü çalar)
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: (_onLazerTetiklendi || _arkaLazerTetiklendi) ? Colors.redAccent : Colors.white12,
              width: (_onLazerTetiklendi || _arkaLazerTetiklendi) ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: _lazerKutu("Ön Lazer", _onLazerTetiklendi),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _lazerKutu("Arka Lazer", _arkaLazerTetiklendi),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _lazerKutu(String baslik, bool alarmVar) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: alarmVar ? const Color(0xFFDC2626) : const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: alarmVar ? Colors.redAccent.shade100 : Colors.white24,
          width: alarmVar ? 2.5 : 1,
        ),
      ),
      child: Column(
        children: [
          Text(baslik, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
          const SizedBox(height: 3),
          Text(
            !_espBagli
                ? "ESP32 Bekleniyor"
                : (alarmVar ? "ALGILADI! (TÜÜ TÜÜ TÜÜ)" : "Normal"),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: !_espBagli
                  ? Colors.white38
                  : (alarmVar ? Colors.yellowAccent : Colors.greenAccent),
            ),
          ),
        ],
      ),
    );
  }

  Widget _durumSatiri(String isim, bool aktifMi) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("$isim  ➔", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: aktifMi ? const Color(0xFF16A34A).withOpacity(0.25) : Colors.white10,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: aktifMi ? Colors.greenAccent : Colors.white24),
          ),
          child: Text(
            aktifMi ? "Çalışıyor" : "Çalışmıyor",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: aktifMi ? Colors.greenAccent : Colors.white54,
            ),
          ),
        ),
      ],
    );
  }

  // 2. SAYFA: KONTROL EKRANI
  Widget _kontrolSayfasiWidget() {
    bool devamAktif = _espSurusModu == "OTONOM";
    bool ortakIleriAktif = _espSurusModu == "ORTAK_ILERI";
    bool ortakGeriAktif = _espSurusModu == "ORTAK_GERI";

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // STOP & DEVAM
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDC2626),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutYolla("STOP"),
                child: const Text("STOP", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: devamAktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                  foregroundColor: _espBagli ? Colors.white : Colors.white38,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: BorderSide(color: devamAktif ? Colors.greenAccent : Colors.white24, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutYolla("DEVAM_BASLAT"),
                child: Text(
                  devamAktif ? "Devam (Aktif)" : "Devam",
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ],
        ),

        // SOL MOTOR & SAĞ MOTOR
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  children: [
                    const Text("Sol Motor", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.amber)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _motorButon("İleri", Icons.arrow_drop_up_rounded, "SOL_ILERI", true),
                        const SizedBox(width: 6),
                        _motorButon("Geri", Icons.arrow_drop_down_rounded, "SOL_GERI", false),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  children: [
                    const Text("Sağ Motor", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.amber)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _motorButon("İleri", Icons.arrow_drop_up_rounded, "SAG_ILERI", true),
                        const SizedBox(width: 6),
                        _motorButon("Geri", Icons.arrow_drop_down_rounded, "SAG_GERI", false),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // ORTAK BUTON (İLERİ / GERİ)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            children: [
              const Text("Ortak Buton", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.white70)),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ortakIleriAktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                    foregroundColor: _espBagli ? Colors.white : Colors.white38,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: ortakIleriAktif ? Colors.greenAccent : Colors.white24),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                  ),
                  onPressed: () => _ortakSurusEmri("ORTAK_ILERI"),
                  child: Column(
                    children: [
                      const Icon(Icons.keyboard_arrow_up_rounded, size: 24),
                      Text(ortakIleriAktif ? "İleri (ESP32: Aktif)" : "İleri",
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ortakGeriAktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                    foregroundColor: _espBagli ? Colors.white : Colors.white38,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: ortakGeriAktif ? Colors.greenAccent : Colors.white24),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
                    ),
                  ),
                  onPressed: () => _ortakSurusEmri("ORTAK_GERI"),
                  child: Column(
                    children: [
                      Text(ortakGeriAktif ? "Geri (ESP32: Aktif)" : "Geri",
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                      const Icon(Icons.keyboard_arrow_down_rounded, size: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // HIZ KADEMELERİ
        Row(
          children: [
            _hizButonu("Hız Max", "MAX"),
            const SizedBox(width: 8),
            _hizButonu("Hız Orta", "ORTA"),
            const SizedBox(width: 8),
            _hizButonu("Hız Düşük", "DUSUK"),
          ],
        ),
      ],
    );
  }

  Widget _motorButon(String etiket, IconData ikon, String komut, bool ustOk) {
    bool aktif = _espSurusModu == komut;
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) => _komutYolla(komut),
        onTapUp: (_) => _komutYolla("DUR"),
        onTapCancel: () => _komutYolla("DUR"),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: aktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: aktif ? Colors.greenAccent : Colors.white24),
          ),
          child: Column(
            children: [
              if (ustOk) Icon(ikon, size: 22, color: _espBagli ? Colors.greenAccent : Colors.white24),
              Text(
                etiket,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                  color: _espBagli ? Colors.white : Colors.white38,
                ),
              ),
              if (!ustOk) Icon(ikon, size: 22, color: _espBagli ? Colors.amber : Colors.white24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hizButonu(String etiket, String kod) {
    bool aktif = _espBagli && _espHizKademesi == kod;
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: aktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
          foregroundColor: _espBagli ? Colors.white : Colors.white38,
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: BorderSide(color: aktif ? Colors.greenAccent : Colors.white24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () => _komutYolla("HIZ_$kod"),
        child: Text(etiket, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
      ),
    );
  }
}
