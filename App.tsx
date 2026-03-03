import React, { useState } from 'react';
import { GoogleGenAI } from "@google/genai";
import { Search, Globe, Database, Shield, Zap, ArrowRight, Github, Twitter, Linkedin, Mail, History, MapPin, Users } from 'lucide-react';
import { motion, AnimatePresence } from 'motion/react';

// Initialize AI
const ai = new GoogleGenAI({ apiKey: process.env.GEMINI_API_KEY });

function App() {
  const [query, setQuery] = useState('');
  const [result, setResult] = useState<any>(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const handleSearch = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!query.trim()) return;

    setLoading(true);
    setError(null);
    try {
      const response = await ai.models.generateContent({
        model: "gemini-3-flash-preview",
        contents: `Analyze the surname or name: "${query}". Provide its origin, meaning, historical context, and geographical distribution. Return the response in a structured JSON format with keys: "origin", "meaning", "history", "distribution", "variants".`,
        config: {
          responseMimeType: "application/json"
        }
      });
      
      const data = JSON.parse(response.text || '{}');
      setResult(data);
    } catch (err: any) {
      console.error("Error fetching data:", err);
      setError("Failed to analyze name. Please check your connection or try again.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen bg-[#0a0a0a] text-white font-sans selection:bg-emerald-500/30">
      {/* Navigation */}
      <nav className="fixed top-0 w-full z-50 border-b border-white/5 bg-black/50 backdrop-blur-xl">
        <div className="max-w-7xl mx-auto px-6 h-16 flex items-center justify-between">
          <div className="flex items-center gap-2">
            <div className="w-8 h-8 bg-emerald-500 rounded-lg flex items-center justify-center">
              <Database className="w-5 h-5 text-black" />
            </div>
            <span className="text-xl font-bold tracking-tight">ONOMASTICA</span>
          </div>
          <div className="hidden md:flex items-center gap-8 text-sm font-medium text-zinc-400">
            <a href="#" className="hover:text-white transition-colors">Database</a>
            <a href="#" className="hover:text-white transition-colors">API</a>
            <a href="#" className="hover:text-white transition-colors">Research</a>
          </div>
          <button className="px-4 py-2 bg-white text-black text-sm font-bold rounded-full hover:bg-emerald-400 transition-all active:scale-95">
            Get Started
          </button>
        </div>
      </nav>

      {/* Hero Section */}
      <main className="pt-32 pb-20 px-6">
        <div className="max-w-7xl mx-auto">
          <div className="flex flex-col items-center text-center mb-16">
            <motion.div 
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 text-xs font-bold mb-6"
            >
              <Zap className="w-3 h-3" />
              POWERED BY GEMINI 3 FLASH
            </motion.div>
            <motion.h1 
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.1 }}
              className="text-5xl md:text-7xl font-bold tracking-tighter mb-6 bg-gradient-to-b from-white to-zinc-500 bg-clip-text text-transparent"
            >
              Uncover the DNA of <br />Human Identity.
            </motion.h1>
            <motion.p 
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.2 }}
              className="text-zinc-400 text-lg md:text-xl max-w-2xl mb-10 leading-relaxed"
            >
              The world's most advanced onomastic engine. Explore origins, meanings, 
              and historical migrations of names with unprecedented precision.
            </motion.p>

            {/* Search Bar */}
            <motion.form 
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.3 }}
              onSubmit={handleSearch}
              className="w-full max-w-2xl relative group"
            >
              <div className="absolute -inset-1 bg-gradient-to-r from-emerald-500 to-blue-500 rounded-2xl blur opacity-20 group-hover:opacity-40 transition duration-1000"></div>
              <div className="relative flex items-center bg-[#141414] border border-white/10 rounded-2xl p-2 focus-within:border-emerald-500/50 transition-all">
                <Search className="w-6 h-6 text-zinc-500 ml-4" />
                <input 
                  type="text" 
                  value={query}
                  onChange={(e) => setQuery(e.target.value)}
                  placeholder="Enter a surname or name (e.g., 'Rossi', 'Tanaka')"
                  className="flex-1 bg-transparent border-none focus:ring-0 text-lg px-4 py-3 placeholder:text-zinc-600 outline-none"
                />
                <button 
                  type="submit"
                  disabled={loading}
                  className="bg-emerald-500 text-black px-6 py-3 rounded-xl font-bold hover:bg-emerald-400 transition-all flex items-center gap-2 disabled:opacity-50"
                >
                  {loading ? 'Analyzing...' : 'Analyze'}
                  <ArrowRight className="w-4 h-4" />
                </button>
              </div>
            </motion.form>

            {error && (
              <motion.p 
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                className="mt-4 text-red-400 text-sm font-medium"
              >
                {error}
              </motion.p>
            )}
          </div>

          {/* Results Area */}
          <AnimatePresence mode="wait">
            {result && (
              <motion.div 
                initial={{ opacity: 0, scale: 0.98 }}
                animate={{ opacity: 1, scale: 1 }}
                exit={{ opacity: 0, scale: 0.98 }}
                className="grid grid-cols-1 lg:grid-cols-3 gap-6 mt-12"
              >
                <div className="lg:col-span-2 space-y-6">
                  <div className="bg-[#141414] border border-white/5 rounded-3xl p-8 relative overflow-hidden group">
                    <div className="absolute top-0 right-0 p-8 opacity-5 group-hover:opacity-10 transition-opacity">
                      <History className="w-32 h-32" />
                    </div>
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4 flex items-center gap-2">
                      <Database className="w-4 h-4" /> Origin & Etymology
                    </h2>
                    <p className="text-3xl text-zinc-100 leading-tight font-serif italic mb-6">
                      "{result.origin}"
                    </p>
                    <div className="h-px bg-white/5 my-8" />
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4">Meaning</h2>
                    <p className="text-xl text-zinc-300 leading-relaxed">
                      {result.meaning}
                    </p>
                  </div>

                  <div className="bg-[#141414] border border-white/5 rounded-3xl p-8 relative overflow-hidden group">
                    <div className="absolute top-0 right-0 p-8 opacity-5 group-hover:opacity-10 transition-opacity">
                      <Users className="w-32 h-32" />
                    </div>
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4">Historical Context</h2>
                    <p className="text-zinc-400 leading-relaxed text-lg">
                      {result.history}
                    </p>
                  </div>
                </div>

                <div className="space-y-6">
                  <div className="bg-[#141414] border border-white/5 rounded-3xl p-8">
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4 flex items-center gap-2">
                      <Globe className="w-4 h-4" /> Distribution
                    </h2>
                    <p className="text-zinc-400 text-sm mb-6">Primary geographical concentrations and migration patterns.</p>
                    <div className="space-y-3">
                      {(typeof result.distribution === 'string' ? result.distribution.split(',') : []).map((region: string, i: number) => (
                        <div key={i} className="flex items-center justify-between p-4 rounded-2xl bg-white/5 border border-white/5 hover:bg-white/10 transition-colors">
                          <span className="text-sm font-medium flex items-center gap-2">
                            <MapPin className="w-3 h-3 text-emerald-500" />
                            {region.trim()}
                          </span>
                          <div className="w-1.5 h-1.5 rounded-full bg-emerald-500 shadow-[0_0_8px_rgba(16,185,129,0.6)]" />
                        </div>
                      ))}
                    </div>
                  </div>

                  <div className="bg-[#141414] border border-white/5 rounded-3xl p-8">
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4">Variants</h2>
                    <div className="flex flex-wrap gap-2">
                      {(typeof result.variants === 'string' ? result.variants.split(',') : []).map((variant: string, i: number) => (
                        <span key={i} className="px-4 py-2 rounded-xl bg-zinc-800 text-sm font-medium text-zinc-300 border border-white/5 hover:border-emerald-500/30 transition-colors">
                          {variant.trim()}
                        </span>
                      ))}
                    </div>
                  </div>
                </div>
              </motion.div>
            )}
          </AnimatePresence>

          {/* Features Grid */}
          {!result && (
            <div className="grid grid-cols-1 md:grid-cols-3 gap-8 mt-24">
              <div className="p-8 rounded-3xl bg-zinc-900/50 border border-white/5 hover:border-emerald-500/30 transition-all group">
                <div className="w-12 h-12 rounded-2xl bg-emerald-500/10 flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
                  <Database className="w-6 h-6 text-emerald-500" />
                </div>
                <h3 className="text-xl font-bold mb-3">Global Database</h3>
                <p className="text-zinc-500 leading-relaxed">Access records from over 200 countries and thousands of linguistic groups.</p>
              </div>
              <div className="p-8 rounded-3xl bg-zinc-900/50 border border-white/5 hover:border-blue-500/30 transition-all group">
                <div className="w-12 h-12 rounded-2xl bg-blue-500/10 flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
                  <Shield className="w-6 h-6 text-blue-500" />
                </div>
                <h3 className="text-xl font-bold mb-3">Verified Accuracy</h3>
                <p className="text-zinc-500 leading-relaxed">AI-driven analysis cross-referenced with historical and genealogical archives.</p>
              </div>
              <div className="p-8 rounded-3xl bg-zinc-900/50 border border-white/5 hover:border-purple-500/30 transition-all group">
                <div className="w-12 h-12 rounded-2xl bg-purple-500/10 flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
                  <Zap className="w-6 h-6 text-purple-500" />
                </div>
                <h3 className="text-xl font-bold mb-3">Real-time Insights</h3>
                <p className="text-zinc-500 leading-relaxed">Instant semantic processing powered by Google's latest Gemini models.</p>
              </div>
            </div>
          )}
        </div>
      </main>

      {/* Footer */}
      <footer className="border-t border-white/5 py-12 px-6 mt-20">
        <div className="max-w-7xl mx-auto flex flex-col md:flex-row justify-between items-center gap-8">
          <div className="flex items-center gap-2">
            <div className="w-6 h-6 bg-zinc-800 rounded flex items-center justify-center">
              <Database className="w-4 h-4 text-zinc-400" />
            </div>
            <span className="text-sm font-bold tracking-tight text-zinc-400">ONOMASTICA © 2024</span>
          </div>
          <div className="flex items-center gap-6">
            <Github className="w-5 h-5 text-zinc-500 hover:text-white cursor-pointer transition-colors" />
            <Twitter className="w-5 h-5 text-zinc-500 hover:text-white cursor-pointer transition-colors" />
            <Linkedin className="w-5 h-5 text-zinc-500 hover:text-white cursor-pointer transition-colors" />
            <Mail className="w-5 h-5 text-zinc-500 hover:text-white cursor-pointer transition-colors" />
          </div>
          <div className="text-xs text-zinc-600">
            Built with Gemini & React
          </div>
        </div>
      </footer>
    </div>
  );
}

export default App;
