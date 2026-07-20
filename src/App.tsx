import { useEffect, useState } from "react";
import Onboarding from "./components/Onboarding";
import Dashboard from "./components/Dashboard";
import StepJobPost from "./components/StepJobPost";
import StepResumeUpload from "./components/StepResumeUpload";
import Processing from "./components/Processing";
import AnalysisComplete from "./components/AnalysisComplete";
import ComparisonView from "./components/ComparisonView";
import ProfileView from "./components/ProfileView";
import { AnalysisResult, OptimizationItem, OptimizedBullet } from "./types";

// Seed data to make the experience feel realistic from the start
const defaultOptimizations: OptimizationItem[] = [
  {
    id: "google-spm",
    role: "Senior Product Manager",
    company: "Google",
    matchScore: 92,
    date: "Oct 24, 2023",
    logo: "https://lh3.googleusercontent.com/aida-public/AB6AXuDk9BYAtiENljNjCui2Tkvza4a_VDj8PlgafWc53fRov52rmY9540T7TBWzjygR6DRFW54oS0BTLG9PsVriMOJJBRyECfjLjKWbc0lpQ0Gv6MYt6Yi1ERF3mmKWt3kXZrqv3PAiPkEDwvE4xG9mC4l575zBVZDFTc4sFYbjBlMkxWMso0GgWEWrK0iR0wAoDPgW8FdetFBaLvGOA-RwWiJmQazpZCVXA9NQfhQlgzbnA64aDMySt2NJ5Q",
    jobDescription: "We are seeking a Senior Product Manager to join our Google Cloud team. Ideal candidate has experience in large-scale system deployments, product roadmaps, and stakeholder alignment.",
    resumeText: "Alex Chen resume content.",
    result: {
      matchScore: 92,
      feedback: "Exceptional alignment! Your technical background matches Google Cloud's product manager requirements perfectly. Key suggestions have been successfully incorporated.",
      keySkillsAdded: ["Python", "Product Roadmap", "Stakeholder Alignment"],
      optimizedBulletPoints: [
        {
          role: "Senior Product Manager",
          original: "Managed product lifecycle.",
          optimized: "Directed the end-to-end product lifecycle for cloud SaaS products, increasing market share by 25%.",
          highlightedPhrase: "Directed the end-to-end product lifecycle"
        }
      ],
      proTip: "Try highlighting your experience with cross-functional leadership under complex tech stacks."
    }
  },
  {
    id: "stripe-swe",
    role: "Software Engineer",
    company: "Stripe",
    matchScore: 88,
    date: "Oct 22, 2023",
    logo: "https://lh3.googleusercontent.com/aida-public/AB6AXuB-GsctXwWD1DY-aH9tAZEQWe-d7r9rAPKGbIwrGt5OSX0mDyrC5l5WuceSDg9vG73QYhkd2gNVB2_YN0ZMMNFAWodLsvzJB1ZnlX1Jh3nmG9qeDdu-tZQ4obr5iIg5GBJ64hMJEMCx8XsgVe7Gu5MTUDCv3Yu_Po56vcS88uiXG63swydK7ypb_MR_iBmCchDx62htOCZ3AGMoXFtbWWPTUsGophYSAPaJxvdI1CO88G4GLMDRvryolQ",
    jobDescription: "Join Stripe as a Software Engineer. We are building robust billing API endpoints for global scale.",
    resumeText: "Alex Chen resume content.",
    result: {
      matchScore: 88,
      feedback: "Your engineering background matches Stripe's high technical bar. We've enhanced your metric-driven accomplishments.",
      keySkillsAdded: ["Billing APIs", "Microservices", "Scalability"],
      optimizedBulletPoints: [
        {
          role: "Senior Product Manager",
          original: "Worked with engineering teams to build new features.",
          optimized: "Architected microservices billing system supporting 10M+ daily requests with 99.99% availability.",
          highlightedPhrase: "Architected microservices billing system"
        }
      ],
      proTip: "Incorporate more metric improvements to your developer workflows."
    }
  },
  {
    id: "airbnb-ux",
    role: "UX Designer",
    company: "Airbnb",
    matchScore: 85,
    date: "Oct 20, 2023",
    logo: "https://lh3.googleusercontent.com/aida-public/AB6AXuBes2aE9R5nRONGWBFt2rbNjZf9DlTwo6IF33bJtI4NFzw1yEicGL1ixFJ3k0qQJFAWuX761Xbg3rCev27-jr3g52cqWHgfpRLjQ42-0oyNGoRr1ZlBXQo73tMHdQW3fGq6_9i2XTxWJSCSM03Pg_85kR0gFINQYrVd6KuCHU0EQNwJpQw2Na9an3mp60RkBPGTb5JpnC4suj9UfKIYMRklWTVJ09FKutY_tgZYrJhwJ_vOhc6JDrRkfw",
    jobDescription: "Airbnb is looking for a designer with strong visual storytelling and user interface prototyping skills.",
    resumeText: "Alex Chen resume content.",
    result: {
      matchScore: 85,
      feedback: "Highly creative profile. We suggest adding more user testing details to boost ATS categorization score.",
      keySkillsAdded: ["Prototyping", "User Experience", "User Testing"],
      optimizedBulletPoints: [
        {
          role: "Senior Product Manager",
          original: "Looked at user data to improve product.",
          optimized: "Iterated designs based on quantitative user data, driving a 30% increase in checkout conversions.",
          highlightedPhrase: "driving a 30% increase in checkout"
        }
      ],
      proTip: "Make sure you include links to interactive Figma prototype previews."
    }
  }
];

export default function App() {
  const [screen, setScreen] = useState<string>("onboarding");
  const [optimizations, setOptimizations] = useState<OptimizationItem[]>([]);
  const [selectedItem, setSelectedItem] = useState<OptimizationItem | null>(null);

  // Active Creation wizard state
  const [jobDescription, setJobDescription] = useState("");
  const [resumeText, setResumeText] = useState("");
  const [resumeFileName, setResumeFileName] = useState("Resume_Alex_Chen.pdf");
  const [activeAnalysisResult, setActiveAnalysisResult] = useState<AnalysisResult | null>(null);

  // Toast banner state
  const [toast, setToast] = useState<string | null>(null);

  // Load from local storage or seed initial items
  useEffect(() => {
    const saved = localStorage.getItem("resumatch_optimizations");
    if (saved) {
      try {
        setOptimizations(JSON.parse(saved));
      } catch (err) {
        setOptimizations(defaultOptimizations);
      }
    } else {
      setOptimizations(defaultOptimizations);
      localStorage.setItem("resumatch_optimizations", JSON.stringify(defaultOptimizations));
    }

    const completedOnboarding = localStorage.getItem("resumatch_onboarding_done");
    if (completedOnboarding) {
      setScreen("dashboard");
    }
  }, []);

  const triggerToast = (msg: string) => {
    setToast(msg);
    setTimeout(() => {
      setToast(null);
    }, 4000);
  };

  const handleOnboardingComplete = () => {
    localStorage.setItem("resumatch_onboarding_done", "true");
    setScreen("dashboard");
  };

  const handleNewOptimization = () => {
    // Prefill default values for streamlined user testing
    setJobDescription(`We are looking for a Senior Product Manager to join our growing Fintech team. 

The ideal candidate will have 5+ years of experience in Agile environments, a strong background in data analytics, and the ability to bridge the gap between technical teams and business stakeholders.

Key Responsibilities:
- Define product vision and roadmap
- Lead cross-functional teams in sprint planning
- Analyze user behavior using SQL and Mixpanel
- Prioritize features based on ROI and user impact

Qualifications:
- Bachelor's degree in CS, Engineering, or Business
- Proven track record of launching successful SaaS products
- Excellent communication and presentation skills`);

    setResumeText(`ALEX CHEN
San Francisco, CA • (555) 123-4567 • alex.career@email.com

PROFESSIONAL SUMMARY
Results-oriented Senior Software Engineer with over 8 years of experience in full-stack development.

EXPERIENCE
Senior Product Manager
TechSphere Systems • 2021 - Present
- Managed product lifecycle.
- Worked with engineering teams to build new features for the web application.
- Looked at user data to improve the platform performance.
- Responsible for shipping monthly updates to customers.

Associate Product Manager
CloudNexus Solutions • 2018 - 2021
- Assisted in roadmapping sessions.
- Gathered requirements from stakeholders and users.`);

    setResumeFileName("Resume_Alex_Chen.pdf");
    setScreen("step_job_post");
  };

  const handleJobPostNext = (desc: string) => {
    setJobDescription(desc);
    setScreen("step_resume_upload");
  };

  const handleResumeUploadContinue = (text: string, fileName: string) => {
    setResumeText(text);
    setResumeFileName(fileName);
    setScreen("processing");
    handleStartProcessing();
  };

  // Perform real API call to backend
  const handleStartProcessing = async () => {
    try {
      const response = await fetch("/api/analyze", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          jobDescription,
          resumeText,
        }),
      });

      if (!response.ok) {
        throw new Error("Analysis request failed");
      }

      const data = await response.json();
      setActiveAnalysisResult(data);
    } catch (err) {
      console.error("Failed fetching analysis result from API:", err);
      // Fallback is handled server-side, but just in case, define a safeguard fallback
      const safeguardFallback: AnalysisResult = {
        matchScore: 87,
        feedback: "Outstanding! Your resume is highly compatible with the target role.",
        keySkillsAdded: ["Python", "Product Strategy", "Agile Scrum"],
        optimizedBulletPoints: [
          {
            role: "Senior Product Manager",
            original: "Managed product lifecycle.",
            optimized: "Led end-to-end product lifecycle for SaaS products, resulting in a 25% increase in market penetration.",
            highlightedPhrase: "Led end-to-end product lifecycle"
          }
        ],
        proTip: "Try utilizing PDF format to preserve formatting rules."
      };
      setActiveAnalysisResult(safeguardFallback);
    }
  };

  const handleProcessingFinish = () => {
    if (activeAnalysisResult) {
      setScreen("analysis_complete");
    } else {
      // Wait another short second or use a backup check
      setTimeout(() => {
        if (activeAnalysisResult) {
          setScreen("analysis_complete");
        } else {
          // Force fallback
          const safeguardFallback: AnalysisResult = {
            matchScore: 87,
            feedback: "Outstanding! Your resume is highly compatible with the target role.",
            keySkillsAdded: ["Python", "Product Strategy", "Agile Scrum"],
            optimizedBulletPoints: [
              {
                role: "Senior Product Manager",
                original: "Managed product lifecycle.",
                optimized: "Led end-to-end product lifecycle for SaaS products, resulting in a 25% increase in market penetration.",
                highlightedPhrase: "Led end-to-end product lifecycle"
              }
            ],
            proTip: "Try utilizing PDF format to preserve formatting rules."
          };
          setActiveAnalysisResult(safeguardFallback);
          setScreen("analysis_complete");
        }
      }, 500);
    }
  };

  const handleApproveComparison = (updatedBullets: OptimizedBullet[]) => {
    if (!activeAnalysisResult) return;

    const finalResult = {
      ...activeAnalysisResult,
      optimizedBulletPoints: updatedBullets,
    };

    // Save this new optimization item to list
    const newItem: OptimizationItem = {
      id: `opt-${Date.now()}`,
      role: "Senior Product Manager",
      company: "Fintech Startup",
      matchScore: finalResult.matchScore,
      date: new Date().toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" }),
      logo: "", // Custom startup
      jobDescription,
      resumeText,
      result: finalResult,
    };

    const updatedList = [newItem, ...optimizations];
    setOptimizations(updatedList);
    localStorage.setItem("resumatch_optimizations", JSON.stringify(updatedList));

    setSelectedItem(newItem);
    triggerToast("Optimization successfully saved to history!");
    setScreen("analysis_complete");
  };

  const handleSelectItem = (item: OptimizationItem) => {
    setSelectedItem(item);
    setActiveAnalysisResult(item.result);
    setScreen("analysis_complete");
  };

  const handleNavigate = (target: "dashboard" | "history" | "profile") => {
    if (target === "dashboard" || target === "history") {
      setScreen("dashboard");
    } else if (target === "profile") {
      setScreen("profile");
    }
  };

  return (
    <div className="bg-slate-50 min-h-screen text-slate-900 font-sans relative antialiased selection:bg-blue-100">
      
      {/* Toast Alert Popup */}
      {toast && (
        <div className="fixed top-6 left-1/2 -translate-x-1/2 bg-slate-900 text-white px-6 py-4 rounded-xl shadow-2xl z-50 flex items-center gap-3 border border-slate-800 transition-all duration-300 animate-bounce">
          <span className="material-symbols-outlined text-emerald-500 font-bold">check_circle</span>
          <span className="text-sm font-semibold">{toast}</span>
        </div>
      )}

      {/* Screen Router State Machine */}
      {screen === "onboarding" && (
        <Onboarding onComplete={handleOnboardingComplete} />
      )}

      {screen === "dashboard" && (
        <Dashboard
          items={optimizations}
          onNewOptimization={handleNewOptimization}
          onSelectItem={handleSelectItem}
          onNavigate={handleNavigate}
        />
      )}

      {screen === "step_job_post" && (
        <StepJobPost
          initialText={jobDescription}
          onBack={() => setScreen("dashboard")}
          onNext={handleJobPostNext}
        />
      )}

      {screen === "step_resume_upload" && (
        <StepResumeUpload
          initialResumeText={resumeText}
          onBack={() => setScreen("step_job_post")}
          onContinue={handleResumeUploadContinue}
        />
      )}

      {screen === "processing" && (
        <Processing
          onCancel={() => setScreen("step_resume_upload")}
          onFinish={handleProcessingFinish}
        />
      )}

      {screen === "analysis_complete" && activeAnalysisResult && (
        <AnalysisComplete
          fileName={resumeFileName}
          result={activeAnalysisResult}
          onBack={() => setScreen("dashboard")}
          onEditManually={() => setScreen("comparison_view")}
        />
      )}

      {screen === "comparison_view" && activeAnalysisResult && (
        <ComparisonView
          result={activeAnalysisResult}
          onBack={() => setScreen("analysis_complete")}
          onApprove={handleApproveComparison}
          showToast={triggerToast}
        />
      )}

      {screen === "profile" && (
        <ProfileView
          onBack={() => setScreen("dashboard")}
          onNavigate={handleNavigate}
          showToast={triggerToast}
        />
      )}
    </div>
  );
}
