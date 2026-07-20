import { useRef, useState } from "react";
import { AnalysisResult, OptimizedBullet } from "../types";

interface ComparisonViewProps {
  onBack: () => void;
  onApprove: (updatedBullets: OptimizedBullet[]) => void;
  result: AnalysisResult;
  showToast: (msg: string) => void;
}

export default function ComparisonView({
  onBack,
  onApprove,
  result,
  showToast,
}: ComparisonViewProps) {
  const [bullets, setBullets] = useState<OptimizedBullet[]>(result.optimizedBulletPoints);
  const [editingIdx, setEditingIndex] = useState<number | null>(null);
  const [editingText, setEditingText] = useState("");

  const originalRef = useRef<HTMLDivElement>(null);
  const optimizedRef = useRef<HTMLDivElement>(null);

  // Sync scroll between panes
  const handleScroll = (source: "original" | "optimized") => {
    const srcEl = source === "original" ? originalRef.current : optimizedRef.current;
    const destEl = source === "original" ? optimizedRef.current : originalRef.current;

    if (srcEl && destEl) {
      destEl.scrollTop = srcEl.scrollTop;
    }
  };

  const handleEditStart = (idx: number, currentVal: string) => {
    setEditingIndex(idx);
    setEditingText(currentVal);
  };

  const handleEditSave = (idx: number) => {
    const updated = [...bullets];
    updated[idx] = {
      ...updated[idx],
      optimized: editingText,
      // Clear highlightedPhrase or set to full string if modified
      highlightedPhrase: editingText.substring(0, Math.min(25, editingText.length)),
    };
    setBullets(updated);
    setEditingIndex(null);
    showToast("Bullet point modified successfully!");
  };

  const handleReset = () => {
    setBullets(result.optimizedBulletPoints);
    showToast("Changes reset to original AI recommendations.");
  };

  const handleApproveAll = () => {
    onApprove(bullets);
  };

  return (
    <div className="bg-slate-50 min-h-screen text-slate-900 flex flex-col">
      {/* Top Header App Bar */}
      <header className="w-full bg-white border-b border-slate-100 sticky top-0 z-50 h-16 flex items-center justify-between px-6 shadow-sm">
        <div className="flex items-center gap-4">
          <button
            onClick={onBack}
            className="p-2 transition-transform hover:bg-slate-100 rounded-full text-blue-600 flex items-center justify-center cursor-pointer"
            aria-label="Back"
          >
            <span className="material-symbols-outlined font-bold">arrow_back</span>
          </button>
          <h1 className="text-lg md:text-xl font-bold text-blue-800 tracking-tight">
            Comparison View
          </h1>
        </div>

        <div className="hidden md:flex gap-4 items-center">
          <nav className="flex gap-4">
            <span className="text-xs font-semibold text-slate-500 hover:bg-slate-50 px-3 py-2 rounded-lg cursor-pointer">
              Preview
            </span>
            <span className="text-xs font-bold text-blue-600 bg-blue-50 px-3 py-2 rounded-lg cursor-pointer">
              Revision
            </span>
            <span className="text-xs font-semibold text-slate-500 hover:bg-slate-50 px-3 py-2 rounded-lg cursor-pointer">
              Export
            </span>
          </nav>
          <div className="w-px h-6 bg-slate-200"></div>
          <button
            onClick={handleApproveAll}
            className="bg-blue-600 text-white px-5 py-2 rounded-xl font-semibold text-xs shadow-sm hover:bg-blue-700 transition-all cursor-pointer"
          >
            Apply All
          </button>
        </div>
      </header>

      {/* Main Content Pane */}
      <main className="flex-grow max-w-7xl mx-auto w-full p-4 md:p-8 space-y-6">
        
        {/* Comparison Meta Info Header */}
        <div className="flex flex-col md:flex-row md:items-end justify-between gap-4">
          <div>
            <h2 className="text-xl md:text-2xl font-extrabold text-slate-900 tracking-tight mb-1">
              Refining Your Content
            </h2>
            <p className="text-xs md:text-sm text-slate-400 font-medium">
              We've enhanced your bullet points for maximum ATS impact and clarity.
            </p>
          </div>
          <div className="flex items-center gap-3 bg-white px-4 py-2 border border-slate-100 rounded-2xl shadow-sm">
            <div className="bg-emerald-50 text-emerald-700 px-3.5 py-1.5 rounded-full flex items-center gap-1.5 font-bold text-xs">
              <span className="material-symbols-outlined text-[16px] font-bold">auto_awesome</span>
              <span>AI Score: 94/100</span>
            </div>
          </div>
        </div>

        {/* Sync Scrolled Side-by-Side Comparison Bento Grid */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 h-[calc(100vh-270px)] min-h-[500px]">
          
          {/* Left Column: Original Bullets */}
          <div className="flex flex-col gap-3 h-full">
            <div className="flex items-center gap-2 px-2">
              <span className="material-symbols-outlined text-slate-400">history</span>
              <span className="text-xs font-bold text-slate-500 uppercase tracking-wider">
                Original Resume
              </span>
            </div>

            <div
              ref={originalRef}
              onScroll={() => handleScroll("original")}
              className="bg-white rounded-2xl shadow-sm border border-slate-100 p-6 overflow-y-auto h-full flex-grow space-y-8"
              style={{ scrollbarWidth: "thin" }}
            >
              <div className="opacity-60 space-y-6">
                <div>
                  <h3 className="text-sm font-bold text-slate-900 mb-4 border-b border-slate-100 pb-2 uppercase tracking-wide">
                    Professional Experience
                  </h3>
                  
                  {/* Job block 1 */}
                  <div className="space-y-4">
                    <div className="flex justify-between items-start">
                      <div>
                        <div className="text-sm font-bold text-blue-800">Senior Product Manager</div>
                        <div className="text-[11px] text-slate-500 font-medium">
                          TechSphere Systems • 2021 - Present
                        </div>
                      </div>
                    </div>

                    <ul className="list-disc pl-5 space-y-4 text-xs font-medium text-slate-600 leading-relaxed">
                      {bullets
                        .filter((bp) => bp.role === "Senior Product Manager")
                        .map((bp, idx) => (
                          <li key={idx} className="hover:text-slate-800 transition-colors">
                            {bp.original}
                          </li>
                        ))}
                    </ul>
                  </div>

                  {/* Job block 2 */}
                  <div className="space-y-4 mt-8">
                    <div className="flex justify-between items-start">
                      <div>
                        <div className="text-sm font-bold text-blue-800">Associate Product Manager</div>
                        <div className="text-[11px] text-slate-500 font-medium">
                          CloudNexus Solutions • 2018 - 2021
                        </div>
                      </div>
                    </div>

                    <ul className="list-disc pl-5 space-y-4 text-xs font-medium text-slate-600 leading-relaxed">
                      {bullets
                        .filter((bp) => bp.role === "Associate Product Manager")
                        .map((bp, idx) => (
                          <li key={idx} className="hover:text-slate-800 transition-colors">
                            {bp.original}
                          </li>
                        ))}
                    </ul>
                  </div>
                </div>
              </div>
            </div>
          </div>

          {/* Right Column: AI Optimized & Highlighted Bullets */}
          <div className="flex flex-col gap-3 h-full">
            <div className="flex items-center justify-between px-2">
              <div className="flex items-center gap-2">
                <span className="material-symbols-outlined text-emerald-600 font-bold">verified</span>
                <span className="text-xs font-bold text-emerald-700 uppercase tracking-wider">
                  AI Optimized
                </span>
              </div>
              <button
                onClick={() => handleEditStart(0, bullets[0].optimized)}
                className="flex items-center gap-1 text-xs font-bold text-blue-600 hover:underline cursor-pointer"
              >
                <span className="material-symbols-outlined text-[16px]">edit</span>
                Edit All
              </button>
            </div>

            <div
              ref={optimizedRef}
              onScroll={() => handleScroll("optimized")}
              className="bg-white rounded-2xl shadow-sm border-2 border-blue-500/20 p-6 overflow-y-auto h-full flex-grow space-y-8"
              style={{ scrollbarWidth: "thin" }}
            >
              <div className="space-y-6">
                <div>
                  <h3 className="text-sm font-bold text-slate-900 mb-4 border-b border-slate-100 pb-2 uppercase tracking-wide">
                    Professional Experience
                  </h3>

                  {/* Optimized job block 1 */}
                  <div className="space-y-4">
                    <div className="flex justify-between items-start">
                      <div>
                        <div className="text-sm font-bold text-blue-800">Senior Product Manager</div>
                        <div className="text-[11px] text-slate-500 font-medium">
                          TechSphere Systems • 2021 - Present
                        </div>
                      </div>
                    </div>

                    <ul className="list-disc pl-5 space-y-5 text-xs font-medium text-slate-700 leading-relaxed">
                      {bullets.map((bp, idx) => {
                        if (bp.role !== "Senior Product Manager") return null;

                        const isEditing = editingIdx === idx;

                        return (
                          <li key={idx} className="relative group">
                            {isEditing ? (
                              <div className="flex items-center gap-2 mt-2 w-full">
                                <input
                                  type="text"
                                  className="flex-grow p-2 text-xs border border-blue-500 rounded-lg outline-none bg-slate-50"
                                  value={editingText}
                                  onChange={(e) => setEditingText(e.target.value)}
                                  onKeyDown={(e) => e.key === "Enter" && handleEditSave(idx)}
                                />
                                <button
                                  onClick={() => handleEditSave(idx)}
                                  className="bg-emerald-600 text-white p-1.5 rounded-lg hover:bg-emerald-700 cursor-pointer"
                                >
                                  <span className="material-symbols-outlined text-sm font-bold">check</span>
                                </button>
                              </div>
                            ) : (
                              <span>
                                {bp.optimized.includes(bp.highlightedPhrase) && bp.highlightedPhrase ? (
                                  <>
                                    {bp.optimized.split(bp.highlightedPhrase)[0]}
                                    <span className="bg-emerald-100 text-emerald-800 px-1 py-0.5 rounded font-bold border-b-2 border-emerald-600">
                                      {bp.highlightedPhrase}
                                    </span>
                                    {bp.optimized.split(bp.highlightedPhrase)[1]}
                                  </>
                                ) : (
                                  bp.optimized
                                )}
                                <button
                                  onClick={() => handleEditStart(idx, bp.optimized)}
                                  className="ml-2 p-1 text-slate-400 hover:text-blue-600 opacity-0 group-hover:opacity-100 transition-opacity inline-flex align-middle cursor-pointer"
                                  aria-label="Edit Bullet"
                                >
                                  <span className="material-symbols-outlined text-sm">edit</span>
                                </button>
                              </span>
                            )}
                          </li>
                        );
                      })}
                    </ul>
                  </div>

                  {/* Optimized job block 2 */}
                  <div className="space-y-4 mt-8">
                    <div className="flex justify-between items-start">
                      <div>
                        <div className="text-sm font-bold text-blue-800">Associate Product Manager</div>
                        <div className="text-[11px] text-slate-500 font-medium">
                          CloudNexus Solutions • 2018 - 2021
                        </div>
                      </div>
                    </div>

                    <ul className="list-disc pl-5 space-y-5 text-xs font-medium text-slate-700 leading-relaxed">
                      {bullets.map((bp, idx) => {
                        if (bp.role !== "Associate Product Manager") return null;

                        const isEditing = editingIdx === idx;

                        return (
                          <li key={idx} className="relative group">
                            {isEditing ? (
                              <div className="flex items-center gap-2 mt-2 w-full">
                                <input
                                  type="text"
                                  className="flex-grow p-2 text-xs border border-blue-500 rounded-lg outline-none bg-slate-50"
                                  value={editingText}
                                  onChange={(e) => setEditingText(e.target.value)}
                                  onKeyDown={(e) => e.key === "Enter" && handleEditSave(idx)}
                                />
                                <button
                                  onClick={() => handleEditSave(idx)}
                                  className="bg-emerald-600 text-white p-1.5 rounded-lg hover:bg-emerald-700 cursor-pointer"
                                >
                                  <span className="material-symbols-outlined text-sm font-bold">check</span>
                                </button>
                              </div>
                            ) : (
                              <span>
                                {bp.optimized.includes(bp.highlightedPhrase) && bp.highlightedPhrase ? (
                                  <>
                                    {bp.optimized.split(bp.highlightedPhrase)[0]}
                                    <span className="bg-emerald-100 text-emerald-800 px-1 py-0.5 rounded font-bold border-b-2 border-emerald-600">
                                      {bp.highlightedPhrase}
                                    </span>
                                    {bp.optimized.split(bp.highlightedPhrase)[1]}
                                  </>
                                ) : (
                                  bp.optimized
                                )}
                                <button
                                  onClick={() => handleEditStart(idx, bp.optimized)}
                                  className="ml-2 p-1 text-slate-400 hover:text-blue-600 opacity-0 group-hover:opacity-100 transition-opacity inline-flex align-middle cursor-pointer"
                                  aria-label="Edit Bullet"
                                >
                                  <span className="material-symbols-outlined text-sm">edit</span>
                                </button>
                              </span>
                            )}
                          </li>
                        );
                      })}
                    </ul>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Approve and proceed float panel */}
        <div className="flex flex-col sm:flex-row justify-end gap-3 pt-4">
          <button
            onClick={handleReset}
            className="px-6 py-3 border border-slate-200 text-slate-700 font-semibold text-sm rounded-xl hover:bg-slate-50 cursor-pointer active:scale-98 transition-all"
          >
            Reset Changes
          </button>
          <button
            onClick={handleApproveAll}
            className="px-8 py-3 bg-blue-600 hover:bg-blue-700 text-white font-semibold text-sm rounded-xl shadow-lg shadow-blue-600/10 cursor-pointer active:scale-98 transition-all flex items-center justify-center gap-2"
          >
            <span className="material-symbols-outlined text-lg font-bold">done_all</span>
            Approve and Proceed
          </button>
        </div>
      </main>
    </div>
  );
}
