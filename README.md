# Task App - Task Management with ROI Tracking

A React-based task management application with features for tracking tasks, calculating ROI, and managing priorities.

## ✨ Features

- ✅ Add, edit, and delete tasks
- ✅ View task details and notes
- ✅ Search & filter by status and priority
- ✅ Calculate ROI = Revenue ÷ Time Taken
- ✅ Sort tasks by ROI and priority
- ✅ View summary insights:
  - Total revenue
  - Efficiency
  - Average ROI
  - Performance grade
- ✅ Import & export tasks via CSV
- ✅ Undo delete using a snackbar
- ✅ LocalStorage-based persistence (no backend)

## 🛠️ Tech Stack

- **React 18** - UI framework
- **TypeScript** - Type safety
- **Vite** - Build tool and dev server
- **Material-UI (MUI)** - Component library
- **Emotion** - CSS-in-JS styling

## 🚀 Getting Started

### Prerequisites

- Node.js 18+ 
- npm or yarn

### Installation

```bash
# Install dependencies
npm install

# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

### Running the App

```bash
npm run dev
```

Open [http://localhost:5173](http://localhost:5173) in your browser.

## 🐛 Bug Fixes

All 5 critical bugs have been fixed and documented:

1. ✅ **Double Fetch Issue** - Removed duplicate API calls on page load
2. ✅ **Undo Snackbar Bug** - Fixed state cleanup when snackbar closes
3. ✅ **Unstable Sorting** - Added deterministic tie-breaker (alphabetical by title)
4. ✅ **Double Dialog Opening** - Fixed event propagation on Edit/Delete buttons
5. ✅ **ROI Calculation Errors** - Added validation for division by zero and invalid inputs

See `projectknowledge.md` for detailed documentation of all bug fixes.

## 📁 Project Structure

```
task-glitch/
├── src/
│   ├── components/     # React components
│   │   ├── TaskTable.tsx
│   │   ├── TaskForm.tsx
│   │   ├── TaskDetailsDialog.tsx
│   │   └── ...
│   ├── context/        # Context providers
│   │   ├── TasksContext.tsx
│   │   └── UserContext.tsx
│   ├── hooks/          # Custom hooks
│   │   └── useTasks.ts
│   ├── utils/          # Utility functions
│   │   ├── logic.ts    # ROI calculations & sorting
│   │   ├── csv.ts      # CSV import/export
│   │   └── seed.ts     # Sample data generation
│   ├── App.tsx         # Main app component
│   └── main.tsx        # Entry point
├── public/
│   └── tasks.json      # Initial task data
├── package.json        # Dependencies
└── vite.config.ts     # Vite configuration
```

## 📚 Documentation

- `projectknowledge.md` - Detailed bug fix documentation
- `BUG_VERIFICATION_CHECKLIST.md` - How to verify all bugs are fixed
- `RUN_INSTRUCTIONS.md` - Step-by-step running instructions
- `GITHUB_UPLOAD_GUIDE.md` - Guide for uploading to GitHub

## 🧪 Verification

To verify all bugs are fixed, run:

```bash
./verify-bugs.sh
```

Or check `BUG_VERIFICATION_CHECKLIST.md` for manual verification steps.

## 📝 License

[Add your license here]

live demo of the project :-
https://yuvraj-kumar-task-glitch.vercel.app/

---

**Note:** This project was created as a bug-fixing exercise. All identified bugs have been fixed and documented.

