export default function Packages1Slide() {
  return (
    <div className="slide flex flex-col bg-[#0f172a] px-[4vw] py-[5vh]">
      <div className="mb-[2vh]">
        <span className="text-[1.1vw] font-semibold tracking-widest uppercase text-[#38bdf8]">
          Багц 1 — http
        </span>
      </div>
      <h2 className="text-[3vw] font-extrabold text-[#f1f5f9] mb-[3vh] tracking-tight">
        HTTP хүсэлт (HTTP Requests)
      </h2>
      <div className="flex gap-[3vw] h-full">
        <div className="flex-1 flex flex-col gap-[2vh]">
          <p className="text-[1.7vw] text-[#94a3b8] leading-relaxed">
            HTTP багц нь Dart хэл дээр HTTP/HTTPS хүсэлт (GET, POST, PUT, DELETE) явуулахад хэрэглэнэ. 
            REST API-тай ажиллахдаа JSON response-г Dart object руу хөрвүүлдэг.
          </p>
          <div className="bg-[#1e293b] rounded-[0.8vw] p-[1.5vw] overflow-auto">
            <pre className="text-[1.2vw] text-[#38bdf8] leading-[1.8]">
{`// pubspec.yaml
dependencies:
  http: ^1.2.0

// import хийх
import 'package:http/http.dart' as http;

// GET request жишээ
Future<void> fetchPosts() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts/1'),
  );
  if (response.statusCode == 200) {
    print(response.body);
  } else {
    throw Exception('Failed to load');
  }
}`}
            </pre>
          </div>
          <div className="mt-auto">
            <p className="text-[1.3vw] text-[#64748b]">pub.dev: https://pub.dev/packages/http</p>
          </div>
        </div>
        <div className="w-[1px] bg-[#334155] self-stretch" />
        <div className="flex-1 flex flex-col gap-[2vh]">
          <div className="mb-[1vh]">
            <span className="text-[1.1vw] font-semibold tracking-widest uppercase text-[#818cf8]">
              Багц 2 — shared_preferences
            </span>
          </div>
          <h2 className="text-[3vw] font-extrabold text-[#f1f5f9] tracking-tight">
            Локал хадгалалт (Local Storage)
          </h2>
          <p className="text-[1.7vw] text-[#94a3b8] leading-relaxed">
            shared_preferences нь төхөөрөмжийн key-value store-д бичих/унших функцээр хангана. 
            iOS NSUserDefaults, Android SharedPreferences-тай адил.
          </p>
          <div className="bg-[#1e293b] rounded-[0.8vw] p-[1.5vw] overflow-auto">
            <pre className="text-[1.2vw] text-[#818cf8] leading-[1.8]">
{`// pubspec.yaml
dependencies:
  shared_preferences: ^2.2.0

import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveData() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('username', 'JohnDoe');
  await prefs.setInt('score', 100);
  await prefs.setBool('isLoggedIn', true);
}

Future<void> loadData() async {
  final prefs = await SharedPreferences.getInstance();
  String? name = prefs.getString('username');
  int? score = prefs.getInt('score');
  bool? logged = prefs.getBool('isLoggedIn');
}`}
            </pre>
          </div>
          <div className="mt-auto">
            <p className="text-[1.3vw] text-[#64748b]">pub.dev: https://pub.dev/packages/shared_preferences</p>
          </div>
        </div>
      </div>
    </div>
  );
}
