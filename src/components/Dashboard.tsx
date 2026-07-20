import { OptimizationItem } from "../types";

interface DashboardProps {
  onNewOptimization: () => void;
  onSelectItem: (item: OptimizationItem) => void;
  onNavigate: (target: "dashboard" | "history" | "profile") => void;
  items: OptimizationItem[];
}

export default function Dashboard({
  onNewOptimization,
  onSelectItem,
  onNavigate,
  items,
}: DashboardProps) {
  return (
    <div className="bg-slate-50 min-h-screen text-slate-900 pb-24 md:pb-12">
      {/* Top Header */}
      <header className="w-full bg-white border-b border-slate-100 sticky top-0 z-50 flex items-center justify-between px-6 h-16 shadow-sm">
        <div className="flex items-center gap-3">
          <span className="material-symbols-outlined text-blue-600 font-extrabold text-2xl">
            auto_awesome
          </span>
          <h1 className="text-xl font-bold text-blue-800 tracking-tight">
            ResuMatch AI
          </h1>
        </div>

        {/* Desktop Navigation */}
        <nav className="hidden md:flex gap-6 items-center">
          <button
            onClick={() => onNavigate("dashboard")}
            className="text-sm font-semibold text-blue-600 hover:text-blue-700 cursor-pointer"
          >
            Home
          </button>
          <button
            onClick={() => onNavigate("history")}
            className="text-sm font-medium text-slate-500 hover:text-blue-600 cursor-pointer"
          >
            History
          </button>
          <button
            onClick={() => onNavigate("profile")}
            className="text-sm font-medium text-slate-500 hover:text-blue-600 cursor-pointer"
          >
            Profile
          </button>
        </nav>

        {/* User Account Circle Button */}
        <button
          onClick={() => onNavigate("profile")}
          className="w-10 h-10 rounded-full bg-slate-100 border border-slate-200 flex items-center justify-center hover:bg-slate-200 transition-all cursor-pointer"
          aria-label="Profile"
        >
          <span className="material-symbols-outlined text-slate-600 text-2xl">
            account_circle
          </span>
        </button>
      </header>

      {/* Main Container */}
      <main className="max-w-4xl mx-auto px-4 md:px-8 mt-8 space-y-8">
        
        {/* Welcome Block */}
        <section className="space-y-1">
          <h2 className="text-2xl md:text-3xl font-extrabold text-slate-900 tracking-tight">
            Hello, Alex!
          </h2>
          <p className="text-sm md:text-base text-slate-500 font-medium">
            Ready to land your dream job today?
          </p>
        </section>

        {/* Highlight CTA Banner Card */}
        <div
          onClick={onNewOptimization}
          className="relative overflow-hidden rounded-2xl bg-blue-600 p-6 md:p-8 text-white shadow-xl shadow-blue-500/10 cursor-pointer hover:scale-[1.01] hover:bg-blue-700 active:scale-98 transition-all duration-300 group"
        >
          {/* Subtle Background Brain Icon */}
          <div className="absolute top-0 right-0 p-4 md:p-8 opacity-10 group-hover:scale-110 transition-transform">
            <span className="material-symbols-outlined text-[100px] md:text-[140px] font-thin">
              psychology
            </span>
          </div>

          <div className="relative z-10 flex flex-col gap-4">
            <h3 className="text-xl md:text-2xl font-bold tracking-tight">
              Maximize Your Chances
            </h3>
            <p className="text-sm md:text-base text-blue-100 max-w-lg leading-relaxed">
              Our AI analyzes job descriptions against your resume to find keyword gaps and scoring improvements instantly.
            </p>
            <button className="mt-2 flex items-center gap-2 bg-white text-blue-600 font-semibold px-6 py-3 rounded-xl w-fit shadow-md transition-all group-hover:shadow-lg cursor-pointer">
              <span className="material-symbols-outlined font-bold text-lg">add</span>
              + New Optimization
            </button>
          </div>
        </div>

        {/* Recent Optimizations */}
        <section className="space-y-4">
          <div className="flex items-center justify-between">
            <h4 className="text-lg md:text-xl font-bold text-slate-900 tracking-tight">
              Recent Optimizations
            </h4>
            <button
              onClick={() => onNavigate("history")}
              className="text-sm font-semibold text-blue-600 hover:underline cursor-pointer"
            >
              View All
            </button>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            {items.slice(0, 3).map((item) => (
              <div
                key={item.id}
                onClick={() => onSelectItem(item)}
                className="bg-white p-5 rounded-2xl shadow-sm border border-slate-100 hover:border-blue-200 transition-all cursor-pointer hover:shadow-md flex flex-col justify-between space-y-4 group"
              >
                <div className="flex justify-between items-start gap-4">
                  <div className="flex items-center gap-4">
                    <div className="w-12 h-12 bg-slate-50 border border-slate-100 rounded-xl flex items-center justify-center overflow-hidden flex-shrink-0">
                      {item.logo ? (
                        <img
                          src={item.logo}
                          alt={item.company}
                          className="w-8 h-8 object-contain"
                          referrerPolicy="no-referrer"
                        />
                      ) : (
                        <span className="material-symbols-outlined text-slate-400">
                          domain
                        </span>
                      )}
                    </div>
                    <div>
                      <h5 className="font-bold text-slate-900 text-sm group-hover:text-blue-600 transition-colors">
                        {item.role}
                      </h5>
                      <p className="text-xs text-slate-500 font-medium">{item.company}</p>
                    </div>
                  </div>

                  {/* Match Score Badge */}
                  <div className="bg-emerald-50 text-emerald-700 px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-1 border border-emerald-100 flex-shrink-0">
                    <span>{item.matchScore}% match</span>
                  </div>
                </div>

                <div className="flex items-center justify-between pt-4 border-t border-slate-50">
                  <div className="flex items-center gap-2 text-slate-400">
                    <span className="material-symbols-outlined text-sm">calendar_today</span>
                    <span className="text-xs font-medium">{item.date}</span>
                  </div>
                  <button className="w-8 h-8 flex items-center justify-center rounded-full bg-slate-50 group-hover:bg-blue-50 text-slate-400 group-hover:text-blue-600 transition-colors">
                    <span className="material-symbols-outlined font-bold">chevron_right</span>
                  </button>
                </div>
              </div>
            ))}
          </div>
        </section>

        {/* Pro Tip Section */}
        <section className="bg-blue-50/50 p-5 rounded-2xl border border-blue-100/50 flex items-start gap-4">
          <div className="bg-blue-600 text-white p-2.5 rounded-xl">
            <span className="material-symbols-outlined font-semibold text-xl">lightbulb</span>
          </div>
          <div className="space-y-1">
            <h6 className="font-bold text-blue-800 text-sm">AI Pro Tip</h6>
            <p className="text-xs md:text-sm text-slate-600 leading-relaxed font-medium">
              Adding 'Collaborative Leadership' could boost your Google match by 5%.
            </p>
          </div>
        </section>
      </main>

      {/* Sticky Bottom Nav Bar for mobile */}
      <nav className="md:hidden fixed bottom-0 left-0 w-full flex justify-around items-center h-20 bg-white border-t border-slate-100 shadow-xl z-50">
        <button
          onClick={() => onNavigate("dashboard")}
          className="flex flex-col items-center justify-center text-blue-600 px-4 py-1 active:scale-95 transition-all"
        >
          <span className="material-symbols-outlined font-extrabold text-2xl">home</span>
          <span className="text-xs font-bold mt-1">Home</span>
        </button>
        <button
          onClick={() => onNavigate("history")}
          className="flex flex-col items-center justify-center text-slate-400 hover:text-blue-600 px-4 py-1 active:scale-95 transition-all"
        >
          <span className="material-symbols-outlined text-2xl">history</span>
          <span className="text-xs font-medium mt-1">History</span>
        </button>
        <button
          onClick={() => onNavigate("profile")}
          className="flex flex-col items-center justify-center text-slate-400 hover:text-blue-600 px-4 py-1 active:scale-95 transition-all"
        >
          <span className="material-symbols-outlined text-2xl">person</span>
          <span className="text-xs font-medium mt-1">Profile</span>
        </button>
      </nav>
    </div>
  );
}
