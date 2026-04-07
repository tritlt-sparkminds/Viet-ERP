import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import { visualizer } from "rollup-plugin-visualizer";
import { compression } from "vite-plugin-compression2";
import path from "path";
import fs from "node:fs";

/**
 * Fix: recharts@3 imports 'es-toolkit/compat/X' using the package.json exports glob
 * "./compat/*" → "./compat/*.js", but those flat files don't exist in es-toolkit@1.45.x.
 * The actual files live in dist/compat/{category}/X.js.
 * This plugin resolves them dynamically.
 */
function esToolkitCompatPlugin() {
  const esToolkitRoot = path.resolve(
    __dirname,
    "../../node_modules/es-toolkit/dist/compat",
  );
  const categories = [
    "array",
    "object",
    "math",
    "string",
    "function",
    "predicate",
    "util",
    "_internal",
  ];

  return {
    name: "es-toolkit-compat-resolver",
    resolveId(id: string) {
      const match = id.match(/^es-toolkit\/compat\/(.+)$/);
      if (!match) return null;
      const funcName = match[1];
      for (const category of categories) {
        const filePath = path.join(esToolkitRoot, category, `${funcName}.js`);
        if (fs.existsSync(filePath)) return filePath;
      }
      return null;
    },
  };
}

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [
    react(),
    esToolkitCompatPlugin(),
    visualizer({
      filename: "bundle-stats.html",
      gzipSize: true,
      brotliSize: true,
      template: "treemap",
    }),
    compression({
      algorithms: ["gzip", "brotliCompress"],
      exclude: [/\.(br|gz)$/],
    }),
  ],

  resolve: {
    dedupe: ["react", "react-dom", "react/jsx-runtime"],
    alias: {
      "@": path.resolve(__dirname, "./src"),
      "@components": path.resolve(__dirname, "./src/components"),
      "@pages": path.resolve(__dirname, "./src/pages"),
      "@hooks": path.resolve(__dirname, "./src/hooks"),
      "@stores": path.resolve(__dirname, "./src/stores"),
      "@lib": path.resolve(__dirname, "./src/lib"),
      "@types": path.resolve(__dirname, "./src/types"),
      react: path.resolve("./node_modules/react"),
      "react-dom": path.resolve("./node_modules/react-dom"),
    },
  },

  server: {
    port: 5173,
    open: true,
    proxy: {
      "/api": {
        target: process.env.VITE_API_URL || "http://localhost:3010",
        changeOrigin: true,
        secure: false,
      },
    },
  },

  preview: {
    port: 5173,
  },

  build: {
    outDir: "dist",
    sourcemap: false,
    // Filter out large chunks from modulepreload — they load on demand via lazy routes
    modulePreload: {
      resolveDependencies: (_url, deps, { hostType }) => {
        if (hostType !== "html") return deps;
        return deps.filter(
          (dep) => !dep.includes("charts") && !dep.includes("msw"),
        );
      },
    },
    chunkSizeWarningLimit: 500,
    rollupOptions: {
      output: {
        manualChunks(id) {
          if (id.includes("node_modules")) {
            // Charts + visualization (large, lazy-loaded)
            if (/recharts|d3-|es-toolkit/.test(id)) return "charts";
            // All Radix UI primitives
            if (/@radix-ui/.test(id)) return "ui";
            // React core runtime
            if (/react-dom|react\/|scheduler/.test(id)) return "vendor-react";
            // Router
            if (/react-router/.test(id)) return "vendor-router";
            // Forms + validation
            if (/react-hook-form|@hookform|zod/.test(id)) return "forms";
            // Data fetching
            if (/@tanstack\/react-query/.test(id)) return "query";
            // Data table
            if (/@tanstack\/react-table/.test(id)) return "datatable";
            // Date utilities
            if (/date-fns|react-day-picker/.test(id)) return "dates";
            // Icons
            if (/lucide-react/.test(id)) return "icons";
            // HTTP client
            if (/axios/.test(id)) return "http";
            // MSW + its dependencies (loaded async, never blocks render)
            if (
              /msw|@mswjs|tough-cookie|tldts|statuses|cookie|headers-polyfill|outvariant|is-node-process/.test(
                id,
              )
            )
              return "msw";
          }
        },
        chunkFileNames: "assets/[name]-[hash].js",
        entryFileNames: "assets/[name]-[hash].js",
        assetFileNames: "assets/[name]-[hash].[ext]",
      },
    },
    // Terser for better minification + dead code removal
    minify: "terser",
    terserOptions: {
      compress: {
        drop_console: true,
        drop_debugger: true,
      },
    },
    target: "es2022",
  },

  optimizeDeps: {
    include: ["react", "react-dom", "react-router-dom", "zustand", "axios"],
    exclude: ["es-toolkit"],
  },
});
