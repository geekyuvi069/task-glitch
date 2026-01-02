# How to Run the Task App

## Step-by-Step Instructions

### Step 1: Navigate to the project directory
```bash
cd /home/geekyuvi/task-glitch
```

### Step 2: Install dependencies (if not already installed)
```bash
npm install
```
*This only needs to be done once, or when dependencies change.*

### Step 3: Start the development server
```bash
npm run dev
```

### Step 4: Open your browser
After running `npm run dev`, you should see output like:
```
  VITE v5.x.x  ready in xxx ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: use --host to expose
```

Open your browser and go to: **http://localhost:5173/**

---

## Alternative: If you get "EMFILE: too many open files" error

If you encounter the EMFILE error, try one of these solutions:

### Option 1: Increase file limit temporarily
```bash
ulimit -n 4096
npm run dev
```

### Option 2: Use polling mode (already configured)
The `vite.config.ts` has been updated to use polling mode, which should help avoid this issue.

### Option 3: Run with different port
```bash
npm run dev -- --port 3000
```

---

## Available Commands

- `npm run dev` - Start development server (with hot reload)
- `npm run build` - Build for production
- `npm run preview` - Preview production build

---

## Troubleshooting

1. **Port already in use?**
   - Kill the process: `lsof -ti:5173 | xargs kill -9`
   - Or use a different port: `npm run dev -- --port 3000`

2. **Dependencies not installed?**
   - Run: `npm install`

3. **Still having issues?**
   - Check Node.js version: `node --version` (should be 18+)
   - Clear node_modules and reinstall:
     ```bash
     rm -rf node_modules package-lock.json
     npm install
     ```

---

## What to Expect

Once running, you should see:
- ✅ Task management interface
- ✅ Add, edit, delete tasks
- ✅ ROI calculations
- ✅ Search and filter functionality
- ✅ All 5 bugs fixed and working correctly

