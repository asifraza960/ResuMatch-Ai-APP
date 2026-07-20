import { useState } from "react";

interface OnboardingProps {
  onComplete: () => void;
}

const slides = [
  {
    title: "Paste any job post, upload your CV",
    description: "Simply share the job details and your current resume to begin the AI optimization process.",
    image: "https://lh3.googleusercontent.com/aida-public/AB6AXuBM7Lt_2ACyO7-ae40zrUwv0hqlOwSJyklo7VRCSyDDyZ8P-eESXb-O9ibIEtYwNOrtyCN9F-S5dGFQBYJTM-_CvIfkj0C5AVXlxfIiLBqxxv2RZq7PKQbhtpKqIEuU7txNIGWMNJb-XIKfV7yuWVvZhOfihMoI-jKpShgs5EymG_Cnh5884TTouUR-QfQMka86yAQre-xSIcnUOuybHhbXyL9-bhXv0AoR96Y4vNn_qDtXo1TtofasMw",
    alt: "A professional 3D isometric illustration of document portal uploading"
  },
  {
    title: "AI matches your skills to the role",
    description: "Our advanced career engine analyzes keywords and identifies exactly what hiring managers are looking for.",
    image: "https://lh3.googleusercontent.com/aida-public/AB6AXuD9pB1KZ5PWy6_IwpLqmuIaqkvWzoUFOkuytIMkf0UTIX_awYIxzQbDZTnQJ3liBCGXjpKrff9saswLB1T8j-UzpTYNJBmMj6o-9_KuqPH_5o3LGb0A8TRK1PaVThmZ3PUPtFaEfTOwzCdTE-VI42BPFFMTrAV7twwYB6D67MKPZwiGO9eRxtqNT9w9pmHJf32F6i92UGK1GWwzXOqgywBYMvPQr51nPzVLpeklYZiwbttFXEJlPVA9Bw",
    alt: "A high-tech digital visualization of a brain-like neural network"
  },
  {
    title: "Get 2 ready-to-send PDF resumes",
    description: "Receive tailored versions of your resume optimized for both humans and ATS systems in seconds.",
    image: "https://lh3.googleusercontent.com/aida-public/AB6AXuDvvE0hSQ6A9jaAk-ZbqHJEQIvCmFlEa-cSvDxiEZHefQvH0vcrAXHSjXkEf2lnO6_XbtWmrk141XmXaE98-ZTm7W_Z9Vo4pa8161aLseRVa8frDJZd3OA6q2fxMHOxZPSQOyIE0cz7OLekokyLbm2guF29SD9QTQQpMT0BuIEtZzMj-bta_n4Ehi3W9b77cqAuAzIVoCBUYUk_nZLnbUVEvI3MxdgziK4fLe94yJXmsD9ARI9JCpSeSg",
    alt: "Two premium, perfectly formatted PDF resume documents"
  }
];

export default function Onboarding({ onComplete }: OnboardingProps) {
  const [currentSlide, setCurrentSlide] = useState(0);

  const handleNext = () => {
    if (currentSlide < slides.length - 1) {
      setCurrentSlide(currentSlide + 1);
    } else {
      onComplete();
    }
  };

  return (
    <div className="bg-white min-h-screen text-slate-900 overflow-hidden flex flex-col relative">
      {/* Top Header with Skip */}
      <header className="absolute top-0 left-0 w-full z-20 flex justify-end p-6">
        <button
          onClick={onComplete}
          className="font-semibold text-sm text-slate-500 hover:text-blue-600 transition-colors px-4 py-2 cursor-pointer"
        >
          Skip
        </button>
      </header>

      {/* Main Content Carousel Viewport */}
      <main className="flex-grow flex flex-col justify-center items-center px-6 py-12">
        <div className="max-w-md w-full space-y-8 flex flex-col items-center">
          
          {/* Card Frame for Artwork */}
          <div className="relative w-full aspect-square bg-slate-50 rounded-2xl overflow-hidden shadow-sm flex items-center justify-center p-6 border border-slate-100">
            <img
              className="w-11/12 h-11/12 object-contain transition-all duration-500 transform scale-100 hover:scale-105"
              referrerPolicy="no-referrer"
              src={slides[currentSlide].image}
              alt={slides[currentSlide].alt}
            />
          </div>

          {/* Texts Section */}
          <div className="text-center space-y-4 px-4 h-36">
            <h1 className="text-2xl md:text-3xl font-extrabold tracking-tight text-slate-950 transition-opacity duration-300">
              {slides[currentSlide].title}
            </h1>
            <p className="text-sm md:text-base text-slate-500 leading-relaxed transition-opacity duration-300">
              {slides[currentSlide].description}
            </p>
          </div>
        </div>
      </main>

      {/* Fixed Sticky Footer for dots & button */}
      <footer className="w-full max-w-md mx-auto px-6 pb-12 flex flex-col items-center space-y-6">
        
        {/* Carousel Indicators */}
        <div className="flex space-x-2">
          {slides.map((_, idx) => (
            <button
              key={idx}
              onClick={() => setCurrentSlide(idx)}
              className={`h-2 rounded-full transition-all duration-300 ${
                currentSlide === idx ? "w-6 bg-blue-600" : "w-2 bg-slate-200 hover:bg-slate-300"
              }`}
              aria-label={`Go to slide ${idx + 1}`}
            />
          ))}
        </div>

        {/* Action Button */}
        <button
          onClick={handleNext}
          className="w-full bg-blue-600 text-white font-semibold py-4 rounded-xl shadow-lg shadow-blue-500/20 active:scale-98 hover:bg-blue-700 hover:shadow-blue-500/30 transition-all duration-200 text-center cursor-pointer"
        >
          {currentSlide === slides.length - 1 ? "Get Started" : "Next"}
        </button>
      </footer>
    </div>
  );
}
