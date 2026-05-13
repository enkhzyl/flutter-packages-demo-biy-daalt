export default function Packages3Slide() {
  return (
    <div className="slide flex flex-col bg-[#0f172a] px-[5vw] py-[6vh]">
      <div className="mb-[2vh]">
        <span className="text-[1.2vw] font-semibold tracking-widest uppercase text-[#818cf8]">
          Багц 5 — qr_flutter
        </span>
      </div>
      <h2 className="text-[3.5vw] font-extrabold text-[#f1f5f9] mb-[4vh] tracking-tight">
        QR Код Үүсгэх
      </h2>
      <p className="text-[1.8vw] text-[#94a3b8] leading-relaxed max-w-[70vw] mb-[4vh]">
        qr_flutter багц нь текстээс QR код зурах, өнгө/background өөрчлөх, 
        embedded image суулгах боломжтой. Бүрэн custom дизайнтай QR код хийхэд тохиромжтой.
      </p>
      <div className="flex gap-[4vw] flex-1">
        <div className="flex-1 flex flex-col gap-[2vh]">
          <h3 className="text-[2vw] font-bold text-[#f1f5f9] mb-[1vh]">Code Snippet</h3>
          <div className="bg-[#1e293b] rounded-[0.8vw] p-[1.5vw] overflow-auto flex-1">
            <pre className="text-[1.2vw] text-[#818cf8] leading-[1.8]">
{`// pubspec.yaml
dependencies:
  qr_flutter: ^4.1.0

import 'package:qr_flutter/qr_flutter.dart';

// Энгийн QR код
QrImageView(
  data: 'https://flutter.dev',
  version: QrVersions.auto,
  size: 200.0,
)

// Өнгөтэй QR код
QrImageView(
  data: 'https://pub.dev',
  version: QrVersions.auto,
  size: 250.0,
  foregroundColor: Colors.teal,
  backgroundColor: Colors.white,
  errorCorrectionLevel: QrErrorCorrectLevel.H,
)

// Embedded image-тэй QR код
QrImageView(
  data: 'Hello Flutter',
  size: 300.0,
  embeddedImage: AssetImage('assets/logo.png'),
  embeddedImageStyle: QrEmbeddedImageStyle(
    size: Size(40, 40),
  ),
)`}
            </pre>
          </div>
        </div>
        <div className="w-[1px] bg-[#334155] self-stretch" />
        <div className="flex-1 flex flex-col gap-[2vh]">
          <h3 className="text-[2vw] font-bold text-[#f1f5f9] mb-[1vh]">Property-ууд</h3>
          <div className="flex flex-col gap-[2vh] flex-1">
            <div className="bg-[#1e293b] rounded-[0.8vw] p-[2vw]">
              <span className="text-[1.6vw] font-bold text-[#38bdf8]">data</span>
              <p className="text-[1.4vw] text-[#94a3b8] mt-[1vh]">
                QR кодонд кодлох текст/URL. String төрөлтэй, хязгааргүй урттай.
              </p>
            </div>
            <div className="bg-[#1e293b] rounded-[0.8vw] p-[2vw]">
              <span className="text-[1.6vw] font-bold text-[#38bdf8]">version</span>
              <p className="text-[1.4vw] text-[#94a3b8] mt-[1vh]">
                QR хувилбар (1-40). Хамгийн их багтаамжтай version сонгохыг QrVersions.auto хариуцна.
              </p>
            </div>
            <div className="bg-[#1e293b] rounded-[0.8vw] p-[2vw]">
              <span className="text-[1.6vw] font-bold text-[#38bdf8]">errorCorrectionLevel</span>
              <p className="text-[1.4vw] text-[#94a3b8] mt-[1vh]">
                L (7%), M (15%), Q (25%), H (30%) — QR код гэмтсэн ч унших чадвар.
              </p>
            </div>
            <div className="bg-[#1e293b] rounded-[0.8vw] p-[2vw]">
              <span className="text-[1.6vw] font-bold text-[#38bdf8]">foregroundColor / backgroundColor</span>
              <p className="text-[1.4vw] text-[#94a3b8] mt-[1vh]">
                QR кодын өнгө, background өнгөгөө тус тусад нь зааж өгнө.
              </p>
            </div>
          </div>
        </div>
      </div>
      <div className="mt-auto pt-[2vh]">
        <p className="text-[1.3vw] text-[#64748b]">pub.dev: https://pub.dev/packages/qr_flutter</p>
      </div>
    </div>
  );
}
