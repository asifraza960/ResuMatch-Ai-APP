import { ChangeEvent, DragEvent, useState } from "react";

interface StepResumeUploadProps {
  onBack: () => void;
  onContinue: (resumeText: string, fileName: string) => void;
  initialResumeText: string;
}

export default function StepResumeUpload({
  onBack,
  onContinue,
  initialResumeText,
}: StepResumeUploadProps) {
  const [fileName, setFileName] = useState("Resume_Alex_Chen.pdf");
  const [fileSize, setFileSize] = useState("250 KB");
  const [resumeText, setResumeText] = useState(initialResumeText);
  const [showEditor, setShowEditor] = useState(false);
  const [isDraggedOver, setIsDraggedOver] = useState(false);

  const handleFileDrop = (e: DragEvent<HTMLDivElement>) => {
    e.preventDefault();
    setIsDraggedOver(false);
    if (e.dataTransfer.files && e.dataTransfer.files[0]) {
      const file = e.dataTransfer.files[0];
      setFileName(file.name);
      const sizeKB = Math.round(file.size / 1024);
      setFileSize(sizeKB > 1024 ? `${(sizeKB / 1024).toFixed(1)} MB` : `${sizeKB} KB`);
      
      // Attempt reading file as text
      const reader = new FileReader();
      reader.onload = (event) => {
        if (event.target?.result) {
          setResumeText(event.target.result as string);
        }
      };
      reader.readAsText(file);
    }
  };

  const handleFileSelect = (e: ChangeEvent<HTMLInputElement>) => {
    if (e.target.files && e.target.files[0]) {
      const file = e.target.files[0];
      setFileName(file.name);
      const sizeKB = Math.round(file.size / 1024);
      setFileSize(sizeKB > 1024 ? `${(sizeKB / 1024).toFixed(1)} MB` : `${sizeKB} KB`);
      
      const reader = new FileReader();
      reader.onload = (event) => {
        if (event.target?.result) {
          setResumeText(event.target.result as string);
        }
      };
      reader.readAsText(file);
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
        <div className="mb-10 max-w-2xl mx-auto">
          <div className="flex items-center justify-between relative mb-2">
            {/* Connector Line */}
            <div className="absolute top-5 left-0 w-full h-0.5 bg-slate-200 -translate-y-1/2 z-0"></div>
            <div className="absolute top-5 left-0 w-1/2 h-0.5 bg-blue-600 -translate-y-1/2 z-0 transition-all duration-500"></div>

            {/* Step 1 */}
            <div className="relative z-10 flex flex-col items-center gap-2">
              <div className="w-10 h-10 rounded-full bg-blue-600 text-white flex items-center justify-center shadow-md">
                <span className="material-symbols-outlined text-lg font-bold">check</span>
              </div>
              <span className="text-xs font-semibold text-blue-600">Details</span>
            </div>

            {/* Step 2 */}
            <div className="relative z-10 flex flex-col items-center gap-2">
              <div className="w-10 h-10 rounded-full bg-blue-600 text-white flex items-center justify-center shadow-md ring-4 ring-blue-100">
                <span className="text-sm font-bold">2</span>
              </div>
              <span className="text-xs font-semibold text-blue-600">Upload</span>
            </div>

            {/* Step 3 */}
            <div className="relative z-10 flex flex-col items-center gap-2">
              <div className="w-10 h-10 rounded-full bg-slate-200 text-slate-500 flex items-center justify-center">
                <span className="text-sm font-bold">3</span>
              </div>
              <span className="text-xs font-semibold text-slate-400">Optimize</span>
            </div>
          </div>
        </div>

        {/* Main Content Title */}
        <section className="text-center max-w-2xl mx-auto space-y-2">
          <h2 className="text-2xl md:text-3xl font-extrabold text-slate-900 tracking-tight">
            Upload your resume
          </h2>
          <p className="text-sm md:text-base text-slate-500 font-medium">
            We'll analyze your PDF to identify key strengths and potential gaps for your target role.
          </p>
        </section>

        {/* Upload Container */}
        <div className="bg-white rounded-2xl shadow-sm border border-slate-100 p-6 md:p-8">
          
          {/* File Dropzone */}
          <div
            onDragOver={(e) => {
              e.preventDefault();
              setIsDraggedOver(true);
            }}
            onDragLeave={() => setIsDraggedOver(false)}
            onDrop={handleFileDrop}
            className={`rounded-xl border-2 border-dashed flex flex-col items-center justify-center p-8 transition-all duration-300 min-h-[300px] relative ${
              isDraggedOver
                ? "bg-blue-50/50 border-blue-400"
                : "bg-slate-50 border-slate-200 hover:bg-slate-100/50 hover:border-slate-300"
            }`}
          >
            {fileName ? (
              /* Simulated Uploaded/Ready File Preview state */
              <div className="w-full max-w-md flex flex-col items-center">
                <div className="relative mb-6">
                  {/* Mock document stack */}
                  <div className="w-24 h-32 bg-white rounded-xl shadow-lg flex flex-col p-4 border border-slate-100 transition-transform hover:scale-102">
                    <div className="w-full h-2 bg-slate-200 rounded mb-2"></div>
                    <div className="w-3/4 h-2 bg-slate-200 rounded mb-4"></div>
                    <div className="w-full h-1 bg-slate-100 rounded mb-1"></div>
                    <div className="w-full h-1 bg-slate-100 rounded mb-1"></div>
                    <div className="w-5/6 h-1 bg-slate-100 rounded mb-1"></div>
                    <div className="mt-auto flex justify-between">
                      <div className="w-5 h-5 rounded-md bg-blue-50 flex items-center justify-center">
                        <span className="material-symbols-outlined text-blue-600 text-[12px] font-bold">description</span>
                      </div>
                      <div className="w-5 h-5 rounded-md bg-emerald-50 flex items-center justify-center">
                        <span className="material-symbols-outlined text-emerald-600 text-[12px] font-bold">done</span>
                      </div>
                    </div>
                  </div>
                  {/* Floating green check badge */}
                  <div className="absolute -bottom-2 -right-2 bg-emerald-600 rounded-full w-8 h-8 flex items-center justify-center shadow-md border-2 border-white">
                    <span className="material-symbols-outlined text-white text-lg font-bold">check_circle</span>
                  </div>
                </div>

                <div className="text-center mb-8">
                  <h3 className="text-lg font-bold text-slate-900 mb-1">{fileName}</h3>
                  <p className="text-xs text-slate-400 font-semibold">{fileSize} • Uploaded just now</p>
                </div>

                {/* Replacement Options */}
                <div className="flex flex-col sm:flex-row gap-3 w-full justify-center">
                  <label className="flex items-center justify-center gap-2 px-6 py-3 rounded-xl border border-slate-200 text-slate-700 font-semibold text-sm hover:bg-slate-50 transition-all cursor-pointer active:scale-95">
                    <span className="material-symbols-outlined text-lg">refresh</span>
                    Replace file
                    <input type="file" className="hidden" accept=".pdf,.doc,.docx,.txt" onChange={handleFileSelect} />
                  </label>

                  <button
                    onClick={() => onContinue(resumeText, fileName)}
                    className="flex items-center justify-center gap-2 px-8 py-3 rounded-xl bg-blue-600 text-white font-semibold text-sm shadow-md shadow-blue-600/15 hover:bg-blue-700 hover:shadow-blue-600/25 transition-all cursor-pointer active:scale-95"
                  >
                    Continue
                    <span className="material-symbols-outlined text-lg font-bold">arrow_forward</span>
                  </button>
                </div>

                <button
                  onClick={() => setShowEditor(!showEditor)}
                  className="text-xs text-blue-600 font-semibold mt-4 hover:underline cursor-pointer"
                >
                  {showEditor ? "Hide Plain Text Editor" : "Edit / Paste Plain Text Directly"}
                </button>
              </div>
            ) : (
              /* Drag & Drop prompt state */
              <label className="w-full h-full flex flex-col items-center justify-center cursor-pointer">
                <span className="material-symbols-outlined text-[48px] text-slate-400 mb-4 animate-bounce">
                  cloud_upload
                </span>
                <p className="font-bold text-slate-700 mb-1">Drag and drop your resume file here</p>
                <p className="text-xs text-slate-400 mb-6 font-semibold">PDF, DOCX, or plain text supported</p>
                <span className="px-5 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-semibold rounded-xl text-sm transition-all shadow-md">
                  Choose file
                </span>
                <input type="file" className="hidden" accept=".pdf,.doc,.docx,.txt" onChange={handleFileSelect} />
              </label>
            )}
          </div>

          {/* Edit / Paste Text Editor Area */}
          {showEditor && (
            <div className="mt-6 p-4 border-t border-slate-100 space-y-3">
              <label className="block text-xs font-bold uppercase tracking-wider text-slate-500">
                Resume Content / Paste text:
              </label>
              <textarea
                className="w-full h-64 p-3 text-sm text-slate-700 bg-slate-50 border border-slate-200 rounded-xl outline-none focus:ring-2 focus:ring-blue-500"
                value={resumeText}
                onChange={(e) => setResumeText(e.target.value)}
              />
            </div>
          )}

          {/* Core supportive tags */}
          <div className="mt-8 pt-8 border-t border-slate-100 w-full">
            <div className="flex flex-wrap justify-center gap-6">
              <div className="flex items-center gap-2 text-slate-500">
                <span className="material-symbols-outlined text-[18px] text-blue-600">description</span>
                <span className="text-xs font-semibold">PDF, DOCX supported</span>
              </div>
              <div className="flex items-center gap-2 text-slate-500">
                <span className="material-symbols-outlined text-[18px] text-blue-600">lock</span>
                <span className="text-xs font-semibold">Secure & Private</span>
              </div>
              <div className="flex items-center gap-2 text-slate-500">
                <span className="material-symbols-outlined text-[18px] text-blue-600">bolt</span>
                <span className="text-xs font-semibold">Instant Analysis</span>
              </div>
            </div>
          </div>
        </div>

        {/* Pro Tip Section */}
        <div className="flex items-start gap-4 p-5 bg-blue-50/50 rounded-2xl border border-blue-100/50">
          <div className="bg-blue-600 text-white p-2.5 rounded-xl flex-shrink-0">
            <span className="material-symbols-outlined text-xl">lightbulb</span>
          </div>
          <div>
            <h4 className="font-bold text-blue-800 text-sm mb-1">AI Pro Tip</h4>
            <p className="text-xs md:text-sm text-slate-600 leading-relaxed font-medium">
              Resumes in PDF format are best for preserving layout, ensuring our AI can accurately map your experience to the job requirements.
            </p>
          </div>
        </div>
      </main>
    </div>
  );
}
