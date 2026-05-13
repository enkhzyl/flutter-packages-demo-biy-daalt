export default function Packages2Slide() {
  return (
    <div className="slide flex flex-col bg-[#0f172a] px-[4vw] py-[5vh]">
      <div className="mb-[2vh]">
        <span className="text-[1.1vw] font-semibold tracking-widest uppercase text-[#38bdf8]">
          Багц 3 — provider
        </span>
      </div>
      <h2 className="text-[3vw] font-extrabold text-[#f1f5f9] mb-[3vh] tracking-tight">
        State Management
      </h2>
      <div className="flex gap-[3vw] h-full">
        <div className="flex-1 flex flex-col gap-[2vh]">
          <p className="text-[1.7vw] text-[#94a3b8] leading-relaxed">
            Provider багц нь Flutter-д state-г хялбархан удирдах, 
            Widget tree-г даган rebuild хийх механизм олгоно. ChangeNotifier-тэй хослуулан хэрэглэнэ.
          </p>
          <div className="bg-[#1e293b] rounded-[0.8vw] p-[1.5vw] overflow-auto">
            <pre className="text-[1.2vw] text-[#38bdf8] leading-[1.8]">
{`// pubspec.yaml
dependencies:
  provider: ^6.1.0

import 'package:provider/provider.dart';

// Model бэлдэх
class Counter extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }
}

// main.dart — Provider дээр орох
ChangeNotifierProvider(
  create: (_) => Counter(),
  child: MyApp(),
)

// Widget дотор ашиглах
Consumer<Counter>(
  builder: (context, counter, child) {
    return Text(counter.count.toString());
  },
)`}
            </pre>
          </div>
          <div className="mt-auto">
            <p className="text-[1.3vw] text-[#64748b]">pub.dev: https://pub.dev/packages/provider</p>
          </div>
        </div>
        <div className="w-[1px] bg-[#334155] self-stretch" />
        <div className="flex-1 flex flex-col gap-[2vh]">
          <div className="mb-[1vh]">
            <span className="text-[1.1vw] font-semibold tracking-widest uppercase text-[#818cf8]">
              Багц 4 — lottie
            </span>
          </div>
          <h2 className="text-[3vw] font-extrabold text-[#f1f5f9] tracking-tight">
            Lottie Анимейшн
          </h2>
          <p className="text-[1.7vw] text-[#94a3b8] leading-relaxed">
            Lottie багц нь After Effects-ээс JSON форматад хөрвүүлсэн анимейшн-г 
            Flutter дотор зурах боломж олгоно. assets эсвэл network URL-аас ачаалж болно.
          </p>
          <div className="bg-[#1e293b] rounded-[0.8vw] p-[1.5vw] overflow-auto">
            <pre className="text-[1.2vw] text-[#818cf8] leading-[1.8]">
{`// pubspec.yaml
dependencies:
  lottie: ^3.0.0

import 'package:lottie/lottie.dart';

// Assets-аас ачаалах
Lottie.asset(
  'assets/animations/loading.json',
  width: 200,
  height: 200,
  repeat: true,
  reverse: false,
  animate: true,
)

// Network URL-аас ачаалах
Lottie.network(
  'https://lottie.host/.../data.json',
  onLoaded: (composition) {
    print('Duration: ' + composition.duration.toString());
  },
)`}
            </pre>
          </div>
          <div className="mt-auto">
            <p className="text-[1.3vw] text-[#64748b]">pub.dev: https://pub.dev/packages/lottie</p>
          </div>
        </div>
      </div>
    </div>
  );
}
