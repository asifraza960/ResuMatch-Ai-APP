import { useEffect, useState } from "react";
import { AnalysisResult } from "../types";

interface AnalysisCompleteProps {
  onBack: () => void;
  onEditManually: () => void;
  result: AnalysisResult;
  fileName: string;
}

export default function AnalysisComplete({
  onBack,
  onEditManually,
  result,
  fileName,
}: AnalysisCompleteProps) {
  const [scoreOffset, setScoreOffset] = useState(534); // Circumference for r=85 is ~534
  const [activeTab, setActiveTab] = useState<"ats" | "original">("ats");
  const [zoom, setZoom] = useState(1);

  const circumference = 2 * Math.PI * 85; // 534.07

  useEffect(() => {
    // Animate match score gauge on mount
    const offsetValue = circumference - (result.matchScore / 100) * circumference;
    const timer = setTimeout(() => {
      setScoreOffset(offsetValue);
    }, 200);
    return () => clearTimeout(timer);
  }, [result.matchScore, circumference]);

  const handleZoomIn = () => setZoom((prev) => Math.min(prev + 0.1, 1.3));
  const handleZoomOut = () => setZoom((prev) => Math.max(prev - 0.1, 0.7));

  const handlePrint = () => {
    window.print();
  };

  return (
    <div className="bg-slate-50 min-h-screen text-slate-900 pb-24 md:pb-12 print:bg-white">
      {/* Header bar */}
      <header className="w-full bg-white border-b border-slate-100 sticky top-0 z-50 flex items-center justify-between px-6 h-16 shadow-sm print:hidden">
        <div className="flex items-center gap-4">
          <button
            onClick={onBack}
            className="w-10 h-10 rounded-full hover:bg-slate-100 flex items-center justify-center text-slate-600 cursor-pointer"
            aria-label="Back"
          >
            <span className="material-symbols-outlined font-bold">arrow_back</span>
          </button>
          <h1 className="text-lg md:text-xl font-bold text-blue-800 tracking-tight">
            ResuMatch AI
          </h1>
        </div>
        <div className="hidden md:flex gap-6">
          <button
            onClick={onBack}
            className="text-sm font-semibold text-blue-600 hover:text-blue-700 cursor-pointer"
          >
            Home
          </button>
          <button className="text-sm font-medium text-slate-500 hover:text-blue-600 cursor-pointer">
            History
          </button>
          <button className="text-sm font-medium text-slate-500 hover:text-blue-600 cursor-pointer">
            Profile
          </button>
        </div>
      </header>

      {/* Main Container */}
      <main className="max-w-7xl mx-auto px-4 md:px-8 py-8 print:p-0">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
          
          {/* Left Column: Success Score & Action Panel */}
          <div className="lg:col-span-5 flex flex-col gap-6 print:hidden">
            
            {/* Match Score Gauge Card */}
            <div className="bg-white rounded-2xl p-6 md:p-8 shadow-sm border border-slate-100 flex flex-col items-center text-center relative overflow-hidden">
              <div className="absolute top-0 left-0 w-full h-1 bg-emerald-500"></div>
              
              <h2 className="text-lg md:text-xl font-bold text-slate-900 mb-6 tracking-tight">
                Analysis Complete
              </h2>

              {/* Circular score gauge */}
              <div className="relative w-48 h-48 mb-6">
                <svg className="w-full h-full transform -rotate-90">
                  {/* Track ring */}
                  <circle
                    className="text-slate-100"
                    cx="96"
                    cy="96"
                    fill="transparent"
                    r="85"
                    stroke="currentColor"
                    strokeWidth="10"
                  />
                  {/* Active gauge ring with custom green/emerald tint */}
                  <circle
                    className="text-emerald-500 transition-all duration-1000 ease-out"
                    cx="96"
                    cy="96"
                    fill="transparent"
                    r="85"
                    stroke="currentColor"
                    strokeWidth="10"
                    strokeDasharray={circumference}
                    strokeDashoffset={scoreOffset}
                    strokeLinecap="round"
                    style={{
                      transformOrigin: "center",
                    }}
                  />
                </svg>

                {/* Score percentage text centering */}
                <div className="absolute inset-0 flex flex-col items-center justify-center space-y-0.5">
                  <span className="text-4xl font-extrabold text-slate-950 tracking-tight">
                    {result.matchScore}%
                  </span>
                  <span className="text-[10px] font-bold text-emerald-600 uppercase tracking-wider">
                    Match Score
                  </span>
                </div>
              </div>

              {/* Match description text details */}
              <p className="text-xs md:text-sm text-slate-500 leading-relaxed font-medium mb-6">
                {result.feedback}
              </p>

              {/* Keyword Chips */}
              <div className="flex flex-wrap justify-center gap-2">
                {result.keySkillsAdded.map((skill, idx) => (
                  <span
                    key={idx}
                    className="inline-flex items-center gap-1 px-3.5 py-1.5 bg-emerald-50/50 text-emerald-700 font-bold text-xs rounded-full border border-emerald-100"
                  >
                    <span className="material-symbols-outlined text-sm font-bold">add</span>
                    {skill}
                  </span>
                ))}
              </div>
            </div>

            {/* Downloader & Editor Call-to-Actions */}
            <div className="flex flex-col gap-4">
              <button
                onClick={handlePrint}
                className="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-4 rounded-xl shadow-lg shadow-blue-500/10 flex items-center justify-center gap-2.5 transition-all cursor-pointer active:scale-98"
              >
                <span className="material-symbols-outlined font-bold text-lg">download</span>
                Download ATS PDF
              </button>

              <button
                onClick={handlePrint}
                className="w-full bg-white border border-slate-200 hover:bg-slate-50 text-blue-600 font-semibold py-4 rounded-xl flex items-center justify-center gap-2.5 transition-all cursor-pointer active:scale-98"
              >
                <span className="material-symbols-outlined text-lg font-bold">description</span>
                Download Styled PDF
              </button>

              <button
                onClick={onEditManually}
                className="text-center font-bold text-sm text-slate-500 underline hover:text-blue-600 transition-colors cursor-pointer pt-2"
              >
                Edit manually
              </button>
            </div>
          </div>

          {/* Right Column: Live Resume Document Preview */}
          <div className="lg:col-span-7 w-full">
            <div className="bg-white rounded-2xl shadow-sm border border-slate-100 overflow-hidden flex flex-col min-h-[650px] print:border-none print:shadow-none">
              
              {/* Tabs header */}
              <div className="flex border-b border-slate-100 print:hidden">
                <button
                  onClick={() => setActiveTab("ats")}
                  className={`flex-1 py-4 text-sm font-bold transition-all cursor-pointer ${
                    activeTab === "ats"
                      ? "text-blue-600 border-b-2 border-blue-600 bg-blue-50/10"
                      : "text-slate-500 hover:text-slate-700 hover:bg-slate-50"
                  }`}
                >
                  ATS-Friendly
                </button>
                <button
                  onClick={() => setActiveTab("original")}
                  className={`flex-1 py-4 text-sm font-bold transition-all cursor-pointer ${
                    activeTab === "original"
                      ? "text-blue-600 border-b-2 border-blue-600 bg-blue-50/10"
                      : "text-slate-500 hover:text-slate-700 hover:bg-slate-50"
                  }`}
                >
                  Original Style
                </button>
              </div>

              {/* Preview canvas with controls */}
              <div className="flex-grow bg-slate-100 p-4 md:p-8 relative overflow-hidden flex items-center justify-center print:bg-white print:p-0">
                <div
                  className="w-full max-w-[600px] bg-white shadow-xl rounded-sm aspect-[1/1.414] p-8 md:p-12 overflow-y-auto border border-slate-200/50 print:shadow-none print:border-none transition-transform duration-300"
                  style={{
                    transform: `scale(${zoom})`,
                    transformOrigin: "center top",
                  }}
                >
                  {/* Mock Resume Content */}
                  <div className="border-b-2 border-blue-600 pb-4 mb-6">
                    <h3 className="text-xl md:text-2xl font-extrabold text-slate-900 tracking-tight uppercase">
                      Alex Chen
                    </h3>
                    <p className="text-xs text-slate-500 font-semibold mt-1">
                      San Francisco, CA • (555) 123-4567 • alex.career@email.com
                    </p>
                  </div>

                  <div className="space-y-6">
                    {/* Summary Section */}
                    <div>
                      <h4 className="text-xs font-bold text-blue-600 uppercase tracking-wider mb-2">
                        Professional Summary
                      </h4>
                      <p className="text-[11px] md:text-xs leading-relaxed text-slate-600 font-medium">
                        Results-oriented Senior Software Engineer with over 8 years of experience in full-stack development. Proven track record of leveraging{" "}
                        <span className="bg-emerald-100 text-emerald-800 px-1 py-0.5 rounded font-bold">
                          Python
                        </span>{" "}
                        to optimize backend performance by 40%. Expert in{" "}
                        <span className="bg-emerald-100 text-emerald-800 px-1 py-0.5 rounded font-bold">
                          Project Management
                        </span>{" "}
                        within Agile environments.
                      </p>
                    </div>

                    {/* Accomplishments Section */}
                    <div>
                      <h4 className="text-xs font-bold text-blue-600 uppercase tracking-wider mb-2">
                        Key Accomplishments
                      </h4>
                      <ul className="list-disc pl-4 space-y-2 text-[11px] md:text-xs leading-relaxed text-slate-600 font-medium">
                        <li>
                          Directed a cross-functional team of 12 engineers using{" "}
                          <span className="bg-emerald-100 text-emerald-800 px-1 py-0.5 rounded font-bold">
                            Agile Scrum
                          </span>{" "}
                          methodologies to deliver flagship cloud platform 2 months ahead of schedule.
                        </li>
                        <li>
                          Implemented automated testing suites that reduced deployment errors by 25%, ensuring high availability for 500k+ daily active users.
                        </li>
                        <li>
                          Architected microservices infrastructure that improved system scalability and reduced operational costs by $150k annually.
                        </li>
                      </ul>
                    </div>

                    {/* Work Experience Section */}
                    <div>
                      <h4 className="text-xs font-bold text-blue-600 uppercase tracking-wider mb-2">
                        Professional Experience
                      </h4>
                      
                      <div className="space-y-4">
                        <div>
                          <div className="flex justify-between items-baseline font-bold text-[11px] md:text-xs text-slate-800">
                            <span>TechSphere Systems</span>
                            <span className="text-slate-400 italic">2021 - Present</span>
                          </div>
                          <p className="text-[10px] md:text-[11px] text-slate-500 font-bold mb-1">
                            Senior Product Manager
                          </p>
                          <ul className="list-disc pl-4 space-y-1.5 text-[10px] md:text-[11px] leading-relaxed text-slate-600">
                            {result.optimizedBulletPoints
                              .filter((bp) => bp.role === "Senior Product Manager")
                              .map((bp, idx) => (
                                <li key={idx}>
                                  {activeTab === "ats" ? (
                                    <span>
                                      {/* Highlighting optimized terms */}
                                      {bp.optimized.includes(bp.highlightedPhrase) ? (
                                        <>
                                          {bp.optimized.split(bp.highlightedPhrase)[0]}
                                          <span className="bg-emerald-100 text-emerald-800 px-1 py-0.5 rounded font-bold">
                                            {bp.highlightedPhrase}
                                          </span>
                                          {bp.optimized.split(bp.highlightedPhrase)[1]}
                                        </>
                                      ) : (
                                        bp.optimized
                                      )}
                                    </span>
                                  ) : (
                                    bp.original
                                  )}
                                </li>
                              ))}
                          </ul>
                        </div>

                        <div>
                          <div className="flex justify-between items-baseline font-bold text-[11px] md:text-xs text-slate-800">
                            <span>CloudNexus Solutions</span>
                            <span className="text-slate-400 italic">2018 - 2021</span>
                          </div>
                          <p className="text-[10px] md:text-[11px] text-slate-500 font-bold mb-1">
                            Associate Product Manager
                          </p>
                          <ul className="list-disc pl-4 space-y-1.5 text-[10px] md:text-[11px] leading-relaxed text-slate-600">
                            {result.optimizedBulletPoints
                              .filter((bp) => bp.role === "Associate Product Manager")
                              .map((bp, idx) => (
                                <li key={idx}>
                                  {activeTab === "ats" ? (
                                    <span>
                                      {bp.optimized.includes(bp.highlightedPhrase) ? (
                                        <>
                                          {bp.optimized.split(bp.highlightedPhrase)[0]}
                                          <span className="bg-emerald-100 text-emerald-800 px-1 py-0.5 rounded font-bold">
                                            {bp.highlightedPhrase}
                                          </span>
                                          {bp.optimized.split(bp.highlightedPhrase)[1]}
                                        </>
                                      ) : (
                                        bp.optimized
                                      )}
                                    </span>
                                  ) : (
                                    bp.original
                                  )}
                                </li>
                              ))}
                          </ul>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>

                {/* Floating zoom control widget */}
                <div className="absolute bottom-6 right-6 flex flex-col gap-2 print:hidden z-10">
                  <button
                    onClick={handleZoomIn}
                    className="bg-white hover:bg-slate-50 text-slate-600 font-bold shadow-md w-10 h-10 rounded-full flex items-center justify-center transition-all cursor-pointer"
                    aria-label="Zoom In"
                  >
                    <span className="material-symbols-outlined text-xl">zoom_in</span>
                  </button>
                  <button
                    onClick={handleZoomOut}
                    className="bg-white hover:bg-slate-50 text-slate-600 font-bold shadow-md w-10 h-10 rounded-full flex items-center justify-center transition-all cursor-pointer"
                    aria-label="Zoom Out"
                  >
                    <span className="material-symbols-outlined text-xl">zoom_out</span>
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>

      {/* Floating Action Menu for mobile bottom navigation */}
      <nav className="md:hidden fixed bottom-0 left-0 w-full flex justify-around items-center h-20 bg-white border-t border-slate-100 shadow-xl z-50 print:hidden">
        <button
          onClick={onBack}
          className="flex flex-col items-center justify-center text-slate-400 px-4 py-1 active:scale-95 transition-all"
        >
          <span className="material-symbols-outlined text-2xl">home</span>
          <span className="text-xs font-medium mt-1">Home</span>
        </button>
        <button
          onClick={onBack}
          className="flex flex-col items-center justify-center text-blue-600 px-4 py-1 active:scale-95 transition-all"
        >
          <span className="material-symbols-outlined font-extrabold text-2xl">history</span>
          <span className="text-xs font-bold mt-1">History</span>
        </button>
        <button className="flex flex-col items-center justify-center text-slate-400 hover:text-blue-600 px-4 py-1 active:scale-95 transition-all">
          <span className="material-symbols-outlined text-2xl">person</span>
          <span className="text-xs font-medium mt-1">Profile</span>
        </button>
      </nav>
    </div>
  );
}
