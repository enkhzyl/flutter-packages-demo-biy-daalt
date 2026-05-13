export default function IntroSlide() {
  return (
    <div className="slide flex flex-col bg-[#0f172a] px-[6vw] py-[6vh]">
      <div className="mb-[2vh]">
        <span className="text-[1.2vw] font-semibold tracking-widest uppercase text-[#38bdf8]">
          Оршил
        </span>
      </div>
      <h2 className="text-[3.5vw] font-extrabold text-[#f1f5f9] mb-[5vh] tracking-tight">
        Сонгосон 5 багц
      </h2>
      <div className="grid grid-cols-3 gap-[3vw]">
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] flex flex-col gap-[2vh]">
          <span className="text-[2.5vw] font-bold text-[#38bdf8]">http</span>
          <p className="text-[1.6vw] text-[#94a3b8]">HTTP request явуулах, REST API-тэй ажиллах</p>
          <span className="text-[1.3vw] text-[#64748b] mt-auto">Өгөгдөл татах</span>
        </div>
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] flex flex-col gap-[2vh]">
          <span className="text-[2.5vw] font-bold text-[#38bdf8]">shared_preferences</span>
          <p className="text-[1.6vw] text-[#94a3b8]">Төхөөрөмж дээрх локал key-value хадгалалт</p>
          <span className="text-[1.3vw] text-[#64748b] mt-auto">Өгөгдөл хадгалах</span>
        </div>
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] flex flex-col gap-[2vh]">
          <span className="text-[2.5vw] font-bold text-[#38bdf8]">provider</span>
          <p className="text-[1.6vw] text-[#94a3b8]">Widget tree-д state-г хялбар дамжуулах</p>
          <span className="text-[1.3vw] text-[#64748b] mt-auto">State management</span>
        </div>
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] flex flex-col gap-[2vh]">
          <span className="text-[2.5vw] font-bold text-[#818cf8]">lottie</span>
          <p className="text-[1.6vw] text-[#94a3b8]">After Effects анимейшн-г JSON (Lottie) форматаар харуулах</p>
          <span className="text-[1.3vw] text-[#64748b] mt-auto">Анимейшн</span>
        </div>
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] flex flex-col gap-[2vh]">
          <span className="text-[2.5vw] font-bold text-[#818cf8]">qr_flutter</span>
          <p className="text-[1.6vw] text-[#94a3b8]">QR код үүсгэх, хадгалах, share хийх</p>
          <span className="text-[1.3vw] text-[#64748b] mt-auto">Barcode / QR</span>
        </div>
        <div className="bg-[#1e293b] rounded-[1vw] p-[2.5vw] flex flex-col gap-[2vh]">
          <span className="text-[2.5vw] font-bold text-[#94a3b8]">Зориулалт</span>
          <p className="text-[1.6vw] text-[#94a3b8]">Бүх багцууд UI, data, state, animation, barcode гэх мэт ялгаатай зориулалттай</p>
          <span className="text-[1.3vw] text-[#64748b] mt-auto">Төрөл бүрийн</span>
        </div>
      </div>
    </div>
  );
}
