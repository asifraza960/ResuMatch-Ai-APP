import { useState } from "react";

interface StepJobPostProps {
  onBack: () => void;
  onNext: (jobDescription: string) => void;
  initialText: string;
}

export default function StepJobPost({
  onBack,
  onNext,
  initialText,
}: StepJobPostProps) {
  const [activeTab, setActiveTab] = useState<"paste" | "linkedin">("paste");
  const [jobText, setJobText] = useState(initialText);
  const [linkedinUrl, setLinkedinUrl] = useState("https://www.linkedin.com/jobs/view/37482910");

  const wordCount = jobText.trim().split(/\s+/).filter(Boolean).length;

  const handleContinue = () => {
    if (activeTab === "paste") {
      onNext(jobText);
    } else {
      // Simulate retrieving LinkedIn job post
      onNext(
        `[LinkedIn Scraped Job Details for ${linkedinUrl}]\n\nWe are looking for a Senior Product Manager to join our growing Fintech team. This is a fast-paced role requiring expertise in SQL, data analytics, product strategy, and Agile scrum workflows.`
      );
    }
  };

  return (
    <div className="bg-slate-50 min-h-screen text-slate-900 pb-24 md:pb-12">
      {/* Top Header */}
      <header className="w-full bg-white border-b border-slate-100 sticky top-0 z-50 flex items-center justify-between px-6 h-16 shadow-sm">
        <div className="flex items-center gap-4">
          <button
            onClick={onBack}
            className="w-10 h-10 rounded-full hover:bg-slate-100 flex items-center justify-center transition-colors text-slate-600 cursor-pointer"
            aria-label="Back"
          >
            <span className="material-symbols-outlined font-bold">arrow_back</span>
          </button>
          <h1 className="text-lg md:text-xl font-bold text-blue-800 tracking-tight">
            ResuMatch AI
          </h1>
        </div>
      </header>

      <main className="max-w-4xl mx-auto px-4 md:px-8 py-8 space-y-8">
        
        {/* Progress Stepper */}
        <div className="w-full">
          <div className="flex items-center justify-between mb-2">
            <span className="text-sm font-semibold text-blue-600">Step 1 of 3</span>
            <span className="text-sm font-medium text-slate-500">Add Job Details</span>
          </div>
          <div className="flex gap-2 h-2 w-full">
            <div className="flex-1 bg-blue-600 rounded-full transition-all duration-500"></div>
            <div className="flex-1 bg-slate-200 rounded-full"></div>
            <div className="flex-1 bg-slate-200 rounded-full"></div>
          </div>
        </div>

        {/* Header Section */}
        <section className="space-y-1">
          <h2 className="text-2xl md:text-3xl font-extrabold text-slate-900 tracking-tight">
            What's the dream job?
          </h2>
          <p className="text-sm md:text-base text-slate-500 font-medium">
            Paste the job description or a link to get started with your AI-powered analysis.
          </p>
        </section>

        {/* Main Form Box */}
        <div className="bg-white rounded-2xl shadow-sm border border-slate-100 overflow-hidden">
          
          {/* Tabs */}
          <div className="flex border-b border-slate-100">
            <button
              onClick={() => setActiveTab("paste")}
              className={`flex-1 py-4 text-sm font-semibold transition-all cursor-pointer ${
                activeTab === "paste"
                  ? "text-blue-600 border-b-2 border-blue-600 bg-blue-50/20"
                  : "text-slate-500 hover:text-slate-700 hover:bg-slate-50/50"
              }`}
            >
              Paste text
            </button>
            <button
              onClick={() => setActiveTab("linkedin")}
              className={`flex-1 py-4 text-sm font-semibold transition-all cursor-pointer ${
                activeTab === "linkedin"
                  ? "text-blue-600 border-b-2 border-blue-600 bg-blue-50/20"
                  : "text-slate-500 hover:text-slate-700 hover:bg-slate-50/50"
              }`}
            >
              Paste LinkedIn URL
            </button>
          </div>

          {/* Input Box Content */}
          <div className="p-6">
            {activeTab === "paste" ? (
              <div className="space-y-4">
                <textarea
                  className="w-full h-72 p-4 text-slate-800 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 outline-none resize-none text-sm md:text-base placeholder:text-slate-400"
                  placeholder="Paste the full job description here..."
                  value={jobText}
                  onChange={(e) => setJobText(e.target.value)}
                />

                {/* Info row */}
                <div className="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-2 pt-2 border-t border-slate-100 text-slate-400 text-xs font-medium">
                  <div className="flex items-center gap-1.5">
                    <span className="material-symbols-outlined text-[18px]">info</span>
                    <span>AI works best with 200+ words (Current: {wordCount} words)</span>
                  </div>
                  <div className={jobText.length > 4500 ? "text-red-500" : "text-slate-500"}>
                    <span className="font-bold text-blue-600">{jobText.length}</span> / 5000 characters
                  </div>
                </div>
              </div>
            ) : (
              <div className="space-y-4 py-8">
                <div className="max-w-md mx-auto space-y-2">
                  <label className="block text-xs font-bold uppercase tracking-wider text-slate-400">
                    LinkedIn Job Link
                  </label>
                  <input
                    type="url"
                    className="w-full p-3.5 text-slate-800 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 outline-none text-sm font-medium"
                    placeholder="https://www.linkedin.com/jobs/view/..."
                    value={linkedinUrl}
                    onChange={(e) => setLinkedinUrl(e.target.value)}
                  />
                  <p className="text-[11px] text-slate-400 leading-relaxed font-medium">
                    We'll fetch and automatically extract the skills, responsibilities, and qualifications.
                  </p>
                </div>
              </div>
            )}
          </div>
        </div>

        {/* Core Capabilities info block */}
        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div className="bg-white p-5 rounded-2xl border border-slate-100 flex items-start gap-4">
            <div className="bg-blue-50 p-2.5 rounded-xl text-blue-600">
              <span className="material-symbols-outlined text-2xl">psychology</span>
            </div>
            <div className="space-y-1">
              <h4 className="font-bold text-sm text-slate-900">Smart Extraction</h4>
              <p className="text-xs text-slate-500 leading-relaxed font-medium">
                Our AI automatically extracts keywords, skills, and cultural requirements from your text.
              </p>
            </div>
          </div>

          <div className="bg-white p-5 rounded-2xl border border-slate-100 flex items-start gap-4">
            <div className="bg-emerald-50 p-2.5 rounded-xl text-emerald-600">
              <span className="material-symbols-outlined text-2xl">security</span>
            </div>
            <div className="space-y-1">
              <h4 className="font-bold text-sm text-slate-900">Data Privacy</h4>
              <p className="text-xs text-slate-500 leading-relaxed font-medium">
                Your job data is encrypted and used only for your personal resume matching.
              </p>
            </div>
          </div>
        </div>

        {/* Sticky Mobile Next Button */}
        <div className="md:hidden pt-4">
          <button
            onClick={handleContinue}
            disabled={activeTab === "paste" && !jobText.trim()}
            className="w-full bg-blue-600 disabled:bg-slate-300 text-white py-4 rounded-xl font-semibold shadow-lg hover:bg-blue-700 active:scale-98 transition-all cursor-pointer"
          >
            Next
          </button>
        </div>

        {/* Desktop Footer Action */}
        <div className="hidden md:flex justify-end pt-4">
          <button
            onClick={handleContinue}
            disabled={activeTab === "paste" && !jobText.trim()}
            className="bg-blue-600 disabled:bg-slate-300 text-white px-8 py-4 rounded-xl font-semibold shadow-lg hover:bg-blue-700 active:scale-98 transition-all flex items-center gap-2 cursor-pointer"
          >
            Analyze Job & Continue
            <span className="material-symbols-outlined font-bold text-lg">chevron_right</span>
          </button>
        </div>
      </main>
    </div>
  );
}
