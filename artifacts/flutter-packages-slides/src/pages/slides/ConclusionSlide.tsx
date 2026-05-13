export default function ConclusionSlide() {
  return (
    <div className="slide flex flex-col justify-center items-center bg-[#0f172a] px-[6vw] text-center">
      <h2 className="text-[4vw] font-extrabold text-[#f1f5f9] mb-[5vh] tracking-tight">
        Дүгнэлт
      </h2>
      <div className="flex flex-col gap-[3vh] max-w-[60vw]">
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] text-left">
          <p className="text-[1.8vw] text-[#f1f5f9] leading-relaxed">
            Энэхүү бие даалтыг хийснээр Flutter хөгжүүлэгчдийн хамгийн чухал чадвар болох 
            <span className="text-[#38bdf8] font-semibold"> pub.dev </span> 
            багцын санд хандах, зориулалтаар нь сонгох, суулгах, код дээр ажиллуулах дадлага олсон.
          </p>
        </div>
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] text-left">
          <p className="text-[1.8vw] text-[#f1f5f9] leading-relaxed">
            <span className="text-[#818cf8] font-semibold">http</span> багцаар API-тай холбогдож, 
            <span className="text-[#818cf8] font-semibold"> shared_preferences</span>-ээр локал өгөгдөл хадгалж, 
            <span className="text-[#818cf8] font-semibold"> provider</span>-ээр state удирдан, 
            <span className="text-[#818cf8] font-semibold"> lottie</span>-г анимейшн хийж, 
            <span className="text-[#818cf8] font-semibold"> qr_flutter</span>-ээр QR код үүсгэсэн.
          </p>
        </div>
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] text-left">
          <p className="text-[1.8vw] text-[#f1f5f9] leading-relaxed">
            Эдгээр багцууд нь бодит аппликейшн хөгжүүлэх үед хамгийн өргөн хэрэглэгддэг бөгөөд 
            Flutter экосистемийн хүч чадлыг бүрэн ашиглахад тусална.
          </p>
        </div>
      </div>
      <p className="text-[1.5vw] text-[#64748b] mt-[5vh]">
        2026.05.01 — Flutter Framework
      </p>
    </div>
  );
}
