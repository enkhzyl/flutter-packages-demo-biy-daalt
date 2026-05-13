export default function TitleSlide() {
  return (
    <div className="slide flex flex-col justify-center px-[6vw] bg-[#0f172a]">
      <div className="flex items-center gap-[1vw] mb-[3vh]">
        <div className="w-[3vw] h-[3vw] rounded-[0.6vw] bg-[#38bdf8]" />
        <span className="text-[1.5vw] font-medium text-[#94a3b8] font-[var(--font-mono-family)]">pub.dev</span>
      </div>
      <h1 className="text-[5.5vw] font-extrabold leading-[1.1] tracking-tight text-[#f1f5f9] max-w-[70vw] mb-[3vh]">
        Flutter Package
        <br />
        Хэрэглээ
      </h1>
      <p className="text-[2vw] text-[#94a3b8] max-w-[50vw] mb-[4vh]">
        pub.dev-ээс 5 багц сонгон суулгаж, жишээ кодоор ажиллуулах бие даалт
      </p>
      <div className="flex flex-col gap-[1vh] text-[1.5vw] text-[#94a3b8]">
        <p>Оюутан: [Овог Нэр]</p>
        <p>Код: [Студентийн код]</p>
        <p>Хичээл: Flutter Framework</p>
        <p>Огноо: 2026.05.01</p>
      </div>
    </div>
  );
}
