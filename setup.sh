#!/bin/bash

# Create project directory
mkdir -p onomastica-fresh
cd onomastica-fresh

# Create subdirectories
mkdir -p components services

# Create App.tsx
cat << 'EOF' > App.tsx
import React, { useState } from 'react';
import { GoogleGenAI } from "@google/genai";
import { Search, Globe, Database, Shield, Zap, ArrowRight, Github, Twitter, Linkedin, Mail } from 'lucide-react';
import { motion, AnimatePresence } from 'motion/react';

const ai = new GoogleGenAI({ apiKey: process.env.GEMINI_API_KEY });

function App() {
  const [query, setQuery] = useState('');
  const [result, setResult] = useState<any>(null);
  const [loading, setLoading] = useState(false);

  const handleSearch = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!query.trim()) return;

    setLoading(true);
    try {
      const response = await ai.models.generateContent({
        model: "gemini-2.5-flash",
        contents: \`Analyze the surname or name: "\${query}". Provide its origin, meaning, historical context, and geographical distribution. Return the response in a structured JSON format with keys: "origin", "meaning", "history", "distribution", "variants".\`,
        config: {
          responseMimeType: "application/json"
        }
      });
      
      const data = JSON.parse(response.text || '{}');
      setResult(data);
    } catch (error) {
      console.error("Error fetching data:", error);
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
            <a href="#" className="hover:text-white transition-colors">About</a>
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
              POWERED BY VERTEX AI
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
                  placeholder="Enter a surname or name (e.g., 'Rossi', 'Schmidt', 'Tanaka')"
                  className="flex-1 bg-transparent border-none focus:ring-0 text-lg px-4 py-3 placeholder:text-zinc-600"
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
          </div>

          {/* Results Area */}
          <AnimatePresence mode="wait">
            {result && (
              <motion.div 
                initial={{ opacity: 0, scale: 0.95 }}
                animate={{ opacity: 1, scale: 1 }}
                exit={{ opacity: 0, scale: 0.95 }}
                className="grid grid-cols-1 md:grid-cols-3 gap-6 mt-12"
              >
                <div className="md:col-span-2 space-y-6">
                  <div className="bg-[#141414] border border-white/5 rounded-3xl p-8">
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4">Origin & Etymology</h2>
                    <p className="text-2xl text-zinc-200 leading-relaxed font-serif italic">
                      "{result.origin}"
                    </p>
                    <div className="h-px bg-white/5 my-8" />
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4">Meaning</h2>
                    <p className="text-xl text-zinc-300 leading-relaxed">
                      {result.meaning}
                    </p>
                  </div>

                  <div className="bg-[#141414] border border-white/5 rounded-3xl p-8">
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4">Historical Context</h2>
                    <p className="text-zinc-400 leading-relaxed">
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
                    <div className="space-y-4">
                      {result.distribution?.split(',').map((region: string, i: number) => (
                        <div key={i} className="flex items-center justify-between p-3 rounded-xl bg-white/5 border border-white/5">
                          <span className="text-sm font-medium">{region.trim()}</span>
                          <div className="w-2 h-2 rounded-full bg-emerald-500 shadow-[0_0_8px_rgba(16,185,129,0.6)]" />
                        </div>
                      ))}
                    </div>
                  </div>

                  <div className="bg-[#141414] border border-white/5 rounded-3xl p-8">
                    <h2 className="text-sm font-bold text-emerald-500 uppercase tracking-widest mb-4">Variants</h2>
                    <div className="flex flex-wrap gap-2">
                      {result.variants?.split(',').map((variant: string, i: number) => (
                        <span key={i} className="px-3 py-1 rounded-full bg-zinc-800 text-xs font-medium text-zinc-400 border border-white/5">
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
                <p className="text-zinc-500 leading-relaxed">Instant semantic processing powered by Google's latest Vertex AI models.</p>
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
            Built with Vertex AI & React
          </div>
        </div>
      </footer>
    </div>
  );
}

export default App;
EOF

# Create index.tsx
cat << 'EOF' > index.tsx
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';
import './index.css';

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
EOF

# Create index.html
cat << 'EOF' > index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/vite.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Onomastica - Vertex AI</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/index.tsx"></script>
  </body>
</html>
EOF

# Create server.ts
cat << 'EOF' > server.ts
import express from "express";
import { createServer as createViteServer } from "vite";
import path from "path";

async function startServer() {
  const app = express();
  const PORT = 3000;

  if (process.env.NODE_ENV !== "production") {
    const vite = await createViteServer({
      server: { middlewareMode: true },
      appType: "spa",
    });
    app.use(vite.middlewares);
  } else {
    app.use(express.static(path.join(process.cwd(), "dist")));
    app.get("*", (req, res) => {
      res.sendFile(path.join(process.cwd(), "dist", "index.html"));
    });
  }

  app.listen(PORT, "0.0.0.0", () => {
    console.log(\`Server running on http://localhost:\${PORT}\`);
  });
}

startServer();
EOF

# Create Dockerfile
cat << 'EOF' > Dockerfile
FROM node:20-slim
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]
EOF

# Create package.json
cat << 'EOF' > package.json
{
  "name": "onomastica-vertex-ai",
  "private": true,
  "version": "0.0.0",
  "type": "module",
  "scripts": {
    "dev": "tsx server.ts",
    "build": "vite build",
    "start": "NODE_ENV=production tsx server.ts",
    "lint": "eslint . --ext ts,tsx --report-unused-disable-directives --max-warnings 0"
  },
  "dependencies": {
    "@google/genai": "^0.2.1",
    "express": "^4.18.2",
    "lucide-react": "^0.344.0",
    "motion": "^11.0.8",
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "@types/express": "^4.17.21",
    "@types/react": "^18.2.56",
    "@types/react-dom": "^18.2.19",
    "@vitejs/plugin-react": "^4.2.1",
    "autoprefixer": "^10.4.17",
    "postcss": "^8.4.35",
    "tailwindcss": "^4.0.0",
    "tsx": "^4.7.1",
    "typescript": "^5.2.2",
    "vite": "^5.1.4"
  }
}
EOF

# Create vite.config.ts
cat << 'EOF' > vite.config.ts
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import tailwindcss from '@tailwindcss/vite';

export default defineConfig({
  plugins: [react(), tailwindcss()],
  server: {
    port: 3000,
    host: '0.0.0.0',
  },
});
EOF

# Create tsconfig.json
cat << 'EOF' > tsconfig.json
{
  "compilerOptions": {
    "target": "ESNext",
    "useDefineForClassFields": true,
    "lib": ["DOM", "DOM.Iterable", "ESNext"],
    "allowJs": false,
    "skipLibCheck": true,
    "esModuleInterop": false,
    "allowSyntheticDefaultImports": true,
    "strict": true,
    "forceConsistentCasingInFileNames": true,
    "module": "ESNext",
    "moduleResolution": "Node",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noEmit": true,
    "jsx": "react-transform",
    "jsxImportSource": "react"
  },
  "include": ["src"]
}
EOF

# Create types.ts
cat << 'EOF' > types.ts
export interface OnomasticResult {
  origin: string;
  meaning: string;
  history: string;
  distribution: string;
  variants: string;
}
EOF

# Create metadata.json
cat << 'EOF' > metadata.json
{
  "name": "Onomastica Vertex AI",
  "description": "Advanced onomastic engine powered by Google Vertex AI",
  "requestFramePermissions": []
}
EOF

echo "Setup complete. You can now deploy with:"
echo "gcloud run deploy onomastica-app --source . --region us-central1 --allow-unauthenticated"
