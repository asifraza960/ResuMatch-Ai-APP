interface ProfileViewProps {
  onBack: () => void;
  onNavigate: (target: "dashboard" | "history" | "profile") => void;
  showToast: (msg: string) => void;
}

export default function ProfileView({
  onBack,
  onNavigate,
  showToast,
}: ProfileViewProps) {
  const handleManageSubscription = () => {
    showToast("Opening subscription billing portal...");
  };

  const handleGetInviteLink = () => {
    navigator.clipboard.writeText("https://resumatch.ai/invite?ref=alexchen");
    showToast("Invite link copied to clipboard!");
  };

  const handleLogout = () => {
    showToast("Logging out of ResuMatch AI...");
  };

  return (
    <div className="bg-slate-50 min-h-screen text-slate-900 pb-24 md:pb-12">
      {/* Top App Bar Header */}
      <header className="w-full bg-white border-b border-slate-100 sticky top-0 z-50 h-16 flex items-center justify-between px-6 shadow-sm">
        <div className="flex items-center gap-3">
          <button
            onClick={onBack}
            className="p-2 transition-transform hover:bg-slate-100 rounded-full text-slate-600 flex items-center justify-center cursor-pointer"
            aria-label="Back"
          >
            <span className="material-symbols-outlined font-bold">arrow_back</span>
          </button>
          <h1 className="text-lg md:text-xl font-bold text-blue-800 tracking-tight">
            ResuMatch AI
          </h1>
        </div>

        <div className="flex items-center gap-4">
          <span className="material-symbols-outlined text-slate-500 hover:text-blue-600 cursor-pointer">
            search
          </span>
          <div className="w-8 h-8 rounded-full overflow-hidden border border-slate-200">
            <img
              className="w-full h-full object-cover"
              referrerPolicy="no-referrer"
              src="https://lh3.googleusercontent.com/aida-public/AB6AXuBkaXz7zdzZ8zoDEctWcV9ftdUBvjsRe16xAQh1ibDcEobd0SBeOwNcPbBQ0jTt2ki89nPVyVOw_shyzcRyq_18q_Lj0PirGeuDoIDi6BLStj5Xw0LoKVTDOmvKNQB_VHQMe8ctdImv7FKqSvMSped0hpc3vcma4LtJTUl-RdFNyx5zI9ZjOWxI0kMl7_ELk_UUQYSmwpz8DRHm7WtuI3eerRGk8C3eGnaqf7Ppq0PaQLO2M9_NVO9HRQ"
              alt="Alex Chen portrait"
            />
          </div>
        </div>
      </header>

      {/* Main Container wrapper */}
      <main className="max-w-7xl mx-auto px-4 md:px-8 py-8 space-y-8">
        
        {/* Profile Header Details block */}
        <section className="flex flex-col md:flex-row items-center md:items-start gap-6 border-b border-slate-100 pb-8">
          <div className="relative">
            <div className="w-24 h-24 md:w-32 md:h-32 rounded-full overflow-hidden shadow-md border-4 border-white flex-shrink-0">
              <img
                className="w-full h-full object-cover"
                referrerPolicy="no-referrer"
                src="https://lh3.googleusercontent.com/aida-public/AB6AXuBYUYFk0TC8JRMntwQaYpqZ_1EAhX3YEoVnvcb4KrNp03108qbs1JcRCX2Mvivv7QL-w4kqyNHudvsw9w2xIYc98OmOGUMQx7freWo9pkgy44xo_MQCsc0Vi0tLnnbBPhGQXmDxfbDq_Na43FfqSM8v-JqNqjuKY2fMu6w3mfPaxMdydcOAk-bG20IfOUMyddQUJba98UKedPeXneHJ9W2vb7Z2jBThQDy5pikzDsAK6sgouXudAMq5OA"
                alt="Alex Chen large avatar"
              />
            </div>
            <button
              onClick={() => showToast("Uploading new photo...")}
              className="absolute bottom-1 right-1 bg-blue-600 text-white p-2 rounded-full shadow-md hover:bg-blue-700 transition-colors duration-200 flex items-center justify-center cursor-pointer border border-white"
              aria-label="Edit Profile Photo"
            >
              <span className="material-symbols-outlined text-sm font-bold">edit</span>
            </button>
          </div>

          <div className="text-center md:text-left pt-2 space-y-2">
            <h2 className="text-2xl md:text-3xl font-extrabold text-slate-900 tracking-tight">
              Alex Chen
            </h2>
            <p className="text-sm md:text-base text-slate-500 font-semibold leading-none">
              Senior Product Designer • San Francisco, CA
            </p>
            <div className="pt-1 flex flex-wrap justify-center md:justify-start gap-2">
              <span className="bg-emerald-50 text-emerald-700 border border-emerald-100 px-3.5 py-1 rounded-full font-bold text-xs uppercase tracking-wide">
                Verified Profile
              </span>
              <span className="bg-blue-50 text-blue-700 border border-blue-100 px-3.5 py-1 rounded-full font-bold text-xs uppercase tracking-wide">
                Early Adopter
              </span>
            </div>
          </div>
        </section>

        {/* Bento Columns Grid */}
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
          
          {/* Left Side: Subscription and templates */}
          <div className="lg:col-span-2 space-y-6">
            
            {/* Subscription active block card */}
            <div className="bg-white rounded-2xl p-6 shadow-sm border border-slate-100 space-y-4">
              <div className="flex justify-between items-start">
                <div className="space-y-1">
                  <h3 className="text-lg font-bold text-slate-900 tracking-tight">
                    Pro Plan - Active
                  </h3>
                  <p className="text-xs text-slate-400 font-semibold">
                    Your next billing date is Oct 12, 2023
                  </p>
                </div>
                <span className="material-symbols-outlined text-blue-600 text-3xl">
                  workspace_premium
                </span>
              </div>

              {/* Progress bar */}
              <div className="w-full bg-slate-100 rounded-full h-2 overflow-hidden">
                <div className="bg-blue-600 h-full rounded-full" style={{ width: "65%" }}></div>
              </div>

              <div className="flex flex-col sm:flex-row gap-4 justify-between items-center pt-2">
                <p className="text-xs text-slate-400 font-bold">
                  650 / 1000 AI credits remaining
                </p>
                <button
                  onClick={handleManageSubscription}
                  className="bg-blue-600 hover:bg-blue-700 text-white px-5 py-2.5 rounded-xl font-bold text-xs shadow-md shadow-blue-600/10 cursor-pointer active:scale-98 transition-all"
                >
                  Manage Subscription
                </button>
              </div>
            </div>

            {/* Saved Templates lists */}
            <div className="bg-white rounded-2xl shadow-sm border border-slate-100 overflow-hidden">
              <div className="p-6 border-b border-slate-50 flex justify-between items-center">
                <h3 className="text-sm md:text-base font-bold text-slate-900 uppercase tracking-wider">
                  Saved Templates
                </h3>
                <button
                  onClick={() => showToast("Viewing all saved templates...")}
                  className="text-xs font-bold text-blue-600 hover:underline cursor-pointer"
                >
                  View All
                </button>
              </div>

              <div className="divide-y divide-slate-50">
                {/* Template 1 */}
                <div
                  onClick={() => showToast("Loading Modern Executive Resume template...")}
                  className="p-5 flex items-center gap-4 hover:bg-slate-50 transition-colors cursor-pointer group"
                >
                  <div className="w-12 h-12 rounded-xl bg-blue-50 flex items-center justify-center text-blue-600 flex-shrink-0">
                    <span className="material-symbols-outlined">description</span>
                  </div>
                  <div className="flex-1">
                    <h4 className="font-bold text-sm text-slate-800 group-hover:text-blue-600 transition-colors">
                      Modern Executive Resume
                    </h4>
                    <p className="text-xs text-slate-400 font-medium">Last used 2 days ago • High ATS Score</p>
                  </div>
                  <span className="material-symbols-outlined text-slate-400 group-hover:translate-x-0.5 transition-transform">
                    chevron_right
                  </span>
                </div>

                {/* Template 2 */}
                <div
                  onClick={() => showToast("Loading Creative Portfolio Layout...")}
                  className="p-5 flex items-center gap-4 hover:bg-slate-50 transition-colors cursor-pointer group"
                >
                  <div className="w-12 h-12 rounded-xl bg-emerald-50 flex items-center justify-center text-emerald-600 flex-shrink-0">
                    <span className="material-symbols-outlined">art_track</span>
                  </div>
                  <div className="flex-1">
                    <h4 className="font-bold text-sm text-slate-800 group-hover:text-blue-600 transition-colors">
                      Creative Portfolio Layout
                    </h4>
                    <p className="text-xs text-slate-400 font-medium">Modified Aug 24, 2023</p>
                  </div>
                  <span className="material-symbols-outlined text-slate-400 group-hover:translate-x-0.5 transition-transform">
                    chevron_right
                  </span>
                </div>

                {/* Template 3 */}
                <div
                  onClick={() => showToast("Loading Technical Specialist v2...")}
                  className="p-5 flex items-center gap-4 hover:bg-slate-50 transition-colors cursor-pointer group"
                >
                  <div className="w-12 h-12 rounded-xl bg-amber-50 flex items-center justify-center text-amber-600 flex-shrink-0">
                    <span className="material-symbols-outlined">analytics</span>
                  </div>
                  <div className="flex-1">
                    <h4 className="font-bold text-sm text-slate-800 group-hover:text-blue-600 transition-colors">
                      Technical Specialist v2
                    </h4>
                    <p className="text-xs text-slate-400 font-medium">Created July 15, 2023</p>
                  </div>
                  <span className="material-symbols-outlined text-slate-400 group-hover:translate-x-0.5 transition-transform">
                    chevron_right
                  </span>
                </div>
              </div>
            </div>
          </div>

          {/* Right Side Settings Options list */}
          <div className="space-y-6">
            <div className="bg-white rounded-2xl shadow-sm border border-slate-100 overflow-hidden">
              <div className="p-6 border-b border-slate-50">
                <h3 className="text-xs font-bold uppercase tracking-wider text-slate-400">
                  Account Settings
                </h3>
              </div>

              <div className="p-2 space-y-1">
                {/* Notifications Row */}
                <div
                  onClick={() => showToast("Notifications settings opened")}
                  className="flex items-center justify-between p-4 hover:bg-slate-50 rounded-xl transition-colors cursor-pointer group"
                >
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-10 flex items-center justify-center rounded-full bg-slate-100 text-slate-500">
                      <span className="material-symbols-outlined text-xl">notifications</span>
                    </div>
                    <span className="text-sm font-semibold text-slate-700 group-hover:text-blue-600 transition-colors">
                      Notifications
                    </span>
                  </div>
                  <span className="material-symbols-outlined text-slate-400 group-hover:text-blue-600 transition-colors text-sm">
                    chevron_right
                  </span>
                </div>

                {/* Privacy Row */}
                <div
                  onClick={() => showToast("Privacy settings opened")}
                  className="flex items-center justify-between p-4 hover:bg-slate-50 rounded-xl transition-colors cursor-pointer group"
                >
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-10 flex items-center justify-center rounded-full bg-slate-100 text-slate-500">
                      <span className="material-symbols-outlined text-xl">lock</span>
                    </div>
                    <span className="text-sm font-semibold text-slate-700 group-hover:text-blue-600 transition-colors">
                      Privacy
                    </span>
                  </div>
                  <span className="material-symbols-outlined text-slate-400 group-hover:text-blue-600 transition-colors text-sm">
                    chevron_right
                  </span>
                </div>

                {/* Security Row */}
                <div
                  onClick={() => showToast("Security settings opened")}
                  className="flex items-center justify-between p-4 hover:bg-slate-50 rounded-xl transition-colors cursor-pointer group"
                >
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-10 flex items-center justify-center rounded-full bg-slate-100 text-slate-500">
                      <span className="material-symbols-outlined text-xl">security</span>
                    </div>
                    <span className="text-sm font-semibold text-slate-700 group-hover:text-blue-600 transition-colors">
                      Security
                    </span>
                  </div>
                  <span className="material-symbols-outlined text-slate-400 group-hover:text-blue-600 transition-colors text-sm">
                    chevron_right
                  </span>
                </div>

                {/* Support Row */}
                <div
                  onClick={() => showToast("Support portal loaded")}
                  className="flex items-center justify-between p-4 hover:bg-slate-50 rounded-xl transition-colors cursor-pointer group"
                >
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-10 flex items-center justify-center rounded-full bg-slate-100 text-slate-500">
                      <span className="material-symbols-outlined text-xl">help</span>
                    </div>
                    <span className="text-sm font-semibold text-slate-700 group-hover:text-blue-600 transition-colors">
                      Help & Support
                    </span>
                  </div>
                  <span className="material-symbols-outlined text-slate-400 group-hover:text-blue-600 transition-colors text-sm">
                    chevron_right
                  </span>
                </div>

                <div className="my-2 border-t border-slate-100 mx-4"></div>

                {/* Logout Row */}
                <div
                  onClick={handleLogout}
                  className="flex items-center justify-between p-4 hover:bg-red-50 rounded-xl transition-colors cursor-pointer group"
                >
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-10 flex items-center justify-center rounded-full bg-red-100 text-red-600">
                      <span className="material-symbols-outlined text-xl">logout</span>
                    </div>
                    <span className="text-sm font-semibold text-red-600">
                      Logout
                    </span>
                  </div>
                  <span className="material-symbols-outlined text-red-600 text-sm">
                    chevron_right
                  </span>
                </div>
              </div>
            </div>

            {/* Refer a friend block */}
            <div className="relative bg-blue-600 rounded-2xl p-6 text-white overflow-hidden shadow-md group transition-transform duration-300 hover:scale-[1.01]">
              <div className="relative z-10 flex flex-col gap-4">
                <h4 className="text-lg font-bold tracking-tight">Refer a Friend</h4>
                <p className="text-xs md:text-sm text-blue-100 leading-relaxed font-medium">
                  Get 200 free AI credits for every colleague who joins ResuMatch AI.
                </p>
                <button
                  onClick={handleGetInviteLink}
                  className="bg-white text-blue-600 font-semibold px-4 py-2 rounded-xl text-xs w-fit shadow shadow-blue-800/10 cursor-pointer active:scale-95"
                >
                  Get Invite Link
                </button>
              </div>
              <div className="absolute top-0 right-0 w-32 h-32 bg-white/10 rounded-full -mr-16 -mt-16 blur-2xl"></div>
              <div className="absolute bottom-0 left-0 w-24 h-24 bg-white/5 rounded-full -ml-12 -mb-12 blur-xl"></div>
            </div>
          </div>
        </div>
      </main>

      {/* Mobile navigation bar bottom */}
      <nav className="md:hidden fixed bottom-0 left-0 w-full flex justify-around items-center h-20 bg-white border-t border-slate-100 shadow-xl z-50">
        <button
          onClick={() => onNavigate("dashboard")}
          className="flex flex-col items-center justify-center text-slate-400 hover:text-blue-600 px-4 py-1 active:scale-95 transition-all"
        >
          <span className="material-symbols-outlined text-2xl">home</span>
          <span className="text-xs font-medium mt-1">Home</span>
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
          className="flex flex-col items-center justify-center text-blue-600 px-4 py-1 active:scale-95 transition-all"
        >
          <span className="material-symbols-outlined font-extrabold text-2xl">person</span>
          <span className="text-xs font-bold mt-1">Profile</span>
        </button>
      </nav>
    </div>
  );
}
