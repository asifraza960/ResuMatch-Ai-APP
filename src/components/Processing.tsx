import { useEffect, useState } from "react";

interface ProcessingProps {
  onCancel: () => void;
  onFinish: () => void;
}

const statusPhrases = [
  "Analyzing job requirements...",
  "Optimizing keywords for ATS...",
  "Scoring experience relevance...",
  "Formatting bullet points...",
  "Finalizing your career profile...",
];

export default function Processing({ onCancel, onFinish }: ProcessingProps) {
  const [currentIndex, setCurrentIndex] = useState(0);
  const [timeLeft, setTimeLeft] = useState(13);
  const [progress, setProgress] = useState(15);

  // Status phrases rotation
  useEffect(() => {
    const statusInterval = setInterval(() => {
      setCurrentIndex((prev) => (prev + 1) % statusPhrases.length);
    }, 2500);
    return () => clearInterval(statusInterval);
  }, []);

  // Countdown timer and progress filling
  useEffect(() => {
    const timer = setInterval(() => {
      setTimeLeft((prev) => {
        if (prev <= 1) {
          clearInterval(timer);
          onFinish();
          return 0;
        }
        return prev - 1;
      });

      setProgress((prev) => {
        const next = prev + (100 - prev) * 0.15;
        return next > 98 ? 98 : next;
      });
    }, 1000);

    return () => clearInterval(timer);
  }, [onFinish]);

  return (
    <div className="bg-slate-50 min-h-screen flex flex-col font-sans text-slate-900">
      {/* Top Header */}
      <header className="bg-white border-b border-slate-100 w-full sticky top-0 z-50 flex items-center justify-between px-6 h-16 shadow-sm">
        <div className="flex items-center gap-4">
          <button
            onClick={onCancel}
            className="w-10 h-10 rounded-full hover:bg-slate-100 flex items-center justify-center transition-colors text-slate-600 cursor-pointer"
            aria-label="Back"
          >
            <span className="material-symbols-outlined font-bold">arrow_back</span>
          </button>
          <h1 className="text-xl font-bold text-blue-800 tracking-tight">
            ResuMatch AI
          </h1>
        </div>
      </header>

      {/* Main Canvas Centered */}
      <main className="flex-grow flex items-center justify-center p-6">
        <div className="max-w-md w-full bg-white rounded-2xl shadow-lg p-8 md:p-12 text-center flex flex-col items-center border border-slate-100">
          
          {/* Animated Circular Progress Gauge */}
          <div className="relative w-32 h-32 mb-8">
            <svg className="w-full h-full transform -rotate-90" viewBox="0 0 100 100">
              {/* Outer light track */}
              <circle
                className="text-slate-100 stroke-current"
                cx="50"
                cy="50"
                fill="transparent"
                r="42"
                strokeWidth="6"
              />
              {/* Spinning animated primary overlay circle path */}
              <circle
                className="text-blue-600 stroke-current animate-spin"
                cx="50"
                cy="50"
                fill="transparent"
                r="42"
                strokeWidth="6"
                strokeDasharray="264"
                strokeDashoffset="66"
                strokeLinecap="round"
                style={{
                  transformOrigin: "center",
                  animation: "spin 2s linear infinite",
                }}
              />
            </svg>

            {/* Inner neurology/brain icon absolute centering */}
            <div className="absolute inset-0 flex items-center justify-center">
              <span className="material-symbols-outlined text-blue-600 text-4xl animate-pulse font-bold">
                psychology
              </span>
            </div>
          </div>

          {/* Dynamic Status phrase rotates with transition */}
          <div className="h-14 flex items-center justify-center mb-2">
            <p className="text-lg md:text-xl font-bold text-slate-800 animate-pulse">
              {statusPhrases[currentIndex]}
            </p>
          </div>

          {/* Subtext information details */}
          <p className="text-xs md:text-sm text-slate-400 font-medium leading-relaxed mb-8 max-w-sm">
            Our AI is matching your skills with over 500+ industry-specific ATS parameters to maximize your visibility.
          </p>

          {/* Linear progress tracking indicator */}
          <div className="w-full bg-slate-100 rounded-full h-1.5 mb-4 overflow-hidden">
            <div
              className="bg-blue-600 h-full rounded-full transition-all duration-500 ease-out"
              style={{ width: `${progress}%` }}
            />
          </div>

          <div className="flex justify-between w-full text-xs font-semibold">
            <span className="text-slate-400 animate-pulse">Processing...</span>
            <span className="text-blue-600">
              {timeLeft > 0 ? `Estimated time: ${timeLeft}s` : "Almost ready..."}
            </span>
          </div>
        </div>
      </main>
    </div>
  );
}
