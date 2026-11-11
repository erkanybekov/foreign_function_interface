part of '../main.dart';

// Entrypoint, [BankLabService], [MyApp], and default FFI wiring.
//
// Extracted from the former monolithic `main.dart` for readability; behavior is unchanged.

/// Runs the Material demo shell ([MyApp]).
void main() => runApp(
  MaterialApp(home: Scaffold(appBar: AppBar(title: const Text('Курсы валют')), body: const Center(child: RateScreen()))),
);

class UpdatedLabel extends StatefulWidget {
  // ① чертёж
  const UpdatedLabel({super.key, required this.prefix});
  final String prefix; // данные снаружи — тоже final

  @override
  State<UpdatedLabel> createState() => _UpdatedLabelState(); // ② «повесь блокнот»
}

class _UpdatedLabelState extends State<UpdatedLabel> {
  // ③ блокнот
  DateTime updatedAt = DateTime.now(); // ④ своя память — НЕ final
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        updatedAt = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ⑤ build теперь здесь
    return Column(
      children: [
        Text('${widget.prefix} ${updatedAt.hour}:${updatedAt.minute}: ${updatedAt.second}'),
        // ElevatedButton(
        //   onPressed: () {
        //     setState(() {
        //       updatedAt = DateTime.now();
        //     });
        //   },
        //   child: Text("Update"),
        // ),
      ],
    ); // ⑥
  }
}

class RateText extends StatelessWidget {
  const RateText({super.key, required this.code, required this.rate});

  final String code;
  final double rate;

  @override
  Widget build(BuildContext context) {
    return Text("$code - $rate сом");
  }
}

/// Contract for the banking FFI demos used by [BankFfiLabPage] and tests.
///
/// Implemented by [FfiBankLabService], which delegates to [BankCoreFfi].
abstract class BankLabService {
  int add(int a, int b);
  bool isValidPan(String pan);
  bool isValidIban(String iban);
  RiskScore scoreTransaction(TransactionRiskInput input);
  String nativeErrorMessage(int code);
}

/// Default [BankLabService] backed by [BankCoreFfi] (C/Rust native code).
class FfiBankLabService implements BankLabService {
  FfiBankLabService({BankCoreFfi? core}) : _core = core ?? BankCoreFfi();

  final BankCoreFfi _core;

  @override
  int add(int a, int b) => _core.add(a, b);

  @override
  bool isValidPan(String pan) => _core.isValidPan(pan);

  @override
  bool isValidIban(String iban) => _core.isValidIban(iban);

  @override
  RiskScore scoreTransaction(TransactionRiskInput input) {
    return _core.scoreTransaction(input);
  }

  @override
  String nativeErrorMessage(int code) => _core.nativeErrorMessage(code);
}

/// Root widget: theme, title, and [_HomeShell] with optional DI for tests/benchmarks.
class MyApp extends StatelessWidget {
  const MyApp({super.key, this.service, this.core, this.benchmarkBackendBuilder});

  final BankLabService? service;
  final BankCoreFfi? core;
  final GalaxyBenchmarkBackendBuilder? benchmarkBackendBuilder;

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(brightness: Brightness.light),
    darkTheme: ThemeData(brightness: Brightness.dark),
    home: MaterialApp(home: UserScreen()),
  );
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  bool showPadding = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [MyCounter()])),
    );
  }
}
