# Bug Fix Verification Checklist

This document shows exactly where to check in the code to verify each bug is fixed.

---

## ✅ Bug 1: Double Fetch Issue - VERIFICATION

### File to Check: `src/hooks/useTasks.ts`

### What to Look For:
1. **Open the file** and search for `useEffect`
2. **Should find ONLY ONE `useEffect`** that fetches tasks (around line 65-95)
3. **Should NOT find** a second `useEffect` that does another fetch

### Verification Steps:
```bash
# Count useEffect occurrences - should be 1 (the import doesn't count)
grep -n "useEffect" src/hooks/useTasks.ts
```

**Expected Result:**
- ✅ Only ONE `useEffect` hook (lines 65-95)
- ✅ NO second `useEffect` with `setTimeout` and duplicate fetch
- ✅ The removed code should NOT exist (lines 97-114 were deleted)

### Code Location:
- **Line 65-95**: Single `useEffect` for initial load ✅
- **Line 97-114**: Should NOT exist (was removed) ✅

---

## ✅ Bug 2: Undo Snackbar Bug - VERIFICATION

### Files to Check:
1. `src/hooks/useTasks.ts`
2. `src/context/TasksContext.tsx`
3. `src/App.tsx`

### What to Look For:

#### File 1: `src/hooks/useTasks.ts`
1. **Search for `clearLastDeleted`** - should exist
2. **Check around line 158-160** for the method definition
3. **Check line 162** - should be in the return statement

```typescript
// Should see this around line 158:
const clearLastDeleted = useCallback(() => {
  setLastDeleted(null);
}, []);

// Should see this in return (line 162):
return { ..., clearLastDeleted };
```

#### File 2: `src/context/TasksContext.tsx`
1. **Check interface** - should include `clearLastDeleted: () => void;`
2. **Line 15** should have the method in the interface

#### File 3: `src/App.tsx`
1. **Line 22** - should destructure `clearLastDeleted` from context
2. **Line 23-25** - `handleCloseUndo` should call `clearLastDeleted()`

```typescript
// Line 22 should have:
const { ..., clearLastDeleted } = useTasksContext();

// Line 23-25 should have:
const handleCloseUndo = () => {
  clearLastDeleted();
};
```

### Verification Commands:
```bash
# Check if clearLastDeleted exists in all files
grep -n "clearLastDeleted" src/hooks/useTasks.ts
grep -n "clearLastDeleted" src/context/TasksContext.tsx
grep -n "clearLastDeleted" src/App.tsx

# Check handleCloseUndo implementation
grep -A 2 "handleCloseUndo" src/App.tsx
```

**Expected Result:**
- ✅ `clearLastDeleted` method exists in `useTasks.ts`
- ✅ `clearLastDeleted` in context interface
- ✅ `handleCloseUndo` properly implemented in `App.tsx`

---

## ✅ Bug 3: Unstable Sorting - VERIFICATION

### File to Check: `src/utils/logic.ts`

### What to Look For:
1. **Open the file** and go to `sortTasks` function (around line 33-40)
2. **Check line 40** - should use `localeCompare`, NOT `Math.random()`

### Verification Steps:
```bash
# Check the sortTasks function
grep -A 10 "export function sortTasks" src/utils/logic.ts
```

**Expected Code (Line 33-40):**
```typescript
export function sortTasks(tasks: ReadonlyArray<DerivedTask>): DerivedTask[] {
  return [...tasks].sort((a, b) => {
    const aROI = a.roi ?? -Infinity;
    const bROI = b.roi ?? -Infinity;
    if (bROI !== aROI) return bROI - aROI;
    if (b.priorityWeight !== a.priorityWeight) return b.priorityWeight - a.priorityWeight;
    // ✅ Should see this (NOT Math.random()):
    return a.title.localeCompare(b.title);
  });
}
```

**Expected Result:**
- ✅ Line 40 uses `a.title.localeCompare(b.title)`
- ✅ NO `Math.random()` in the function
- ✅ Comment says "Stable tie-breaker"

### Verification Command:
```bash
# Should NOT find Math.random in sortTasks
grep -B 5 -A 5 "Math.random" src/utils/logic.ts
# If this returns nothing, or returns results NOT in sortTasks, it's fixed ✅
```

---

## ✅ Bug 4: Double Dialog Opening - VERIFICATION

### File to Check: `src/components/TaskTable.tsx`

### What to Look For:
1. **Open the file** and find the Edit button (around line 88-96)
2. **Check line 90** - should have `e.stopPropagation()`
3. **Find the Delete button** (around line 99-106)
4. **Check line 101** - should have `e.stopPropagation()`

### Verification Steps:
```bash
# Check for stopPropagation in button handlers
grep -B 3 -A 3 "stopPropagation" src/components/TaskTable.tsx
```

**Expected Code:**

**Edit Button (Line 88-96):**
```typescript
<IconButton 
  onClick={(e) => {
    e.stopPropagation(); // ✅ Should be here
    handleEditClick(t);
  }} 
  size="small"
>
```

**Delete Button (Line 99-106):**
```typescript
<IconButton 
  onClick={(e) => {
    e.stopPropagation(); // ✅ Should be here
    onDelete(t.id);
  }} 
  size="small" 
  color="error"
>
```

**Expected Result:**
- ✅ Both Edit and Delete buttons have `e.stopPropagation()`
- ✅ Event handlers use arrow functions with `e` parameter
- ✅ `stopPropagation()` is called BEFORE the action

### Verification Command:
```bash
# Count stopPropagation occurrences - should be 2
grep -c "stopPropagation" src/components/TaskTable.tsx
# Should return: 2
```

---

## ✅ Bug 5: ROI Calculation Errors - VERIFICATION

### Files to Check:
1. `src/utils/logic.ts` - ROI calculation function
2. `src/hooks/useTasks.ts` - Data validation on load

### What to Look For:

#### File 1: `src/utils/logic.ts` - `computeROI` function

**Check lines 3-12:**
```typescript
export function computeROI(revenue: number, timeTaken: number): number | null {
  // ✅ Should have validation checks:
  if (typeof revenue !== 'number' || !Number.isFinite(revenue)) return null;
  if (typeof timeTaken !== 'number' || !Number.isFinite(timeTaken)) return null;
  // ✅ Should check for division by zero:
  if (timeTaken <= 0) return null;
  const roi = revenue / timeTaken;
  // ✅ Should check for non-finite results:
  return Number.isFinite(roi) ? roi : null;
}
```

#### File 2: `src/hooks/useTasks.ts` - Data filtering

**Check lines 74-85:**
```typescript
// ✅ Should have filter for invalid tasks:
finalData = finalData.filter(t => {
  return t.id && 
         typeof t.id === 'string' && 
         t.title && 
         typeof t.title === 'string' &&
         typeof t.revenue === 'number' && 
         Number.isFinite(t.revenue) &&
         typeof t.timeTaken === 'number' && 
         Number.isFinite(t.timeTaken) &&
         t.timeTaken > 0;
});
```

### Verification Steps:
```bash
# Check computeROI function
grep -A 10 "export function computeROI" src/utils/logic.ts

# Check for validation in computeROI
grep -n "Number.isFinite\|timeTaken <= 0" src/utils/logic.ts

# Check data filtering in useTasks
grep -A 10 "Filter out invalid tasks" src/hooks/useTasks.ts
```

**Expected Result:**
- ✅ `computeROI` has 3 validation checks (lines 5, 6, 8)
- ✅ Returns `null` for invalid inputs
- ✅ Checks for division by zero (line 8)
- ✅ Validates result is finite (line 11)
- ✅ Data filtering exists in `useTasks.ts` (lines 74-85)
- ✅ NO direct division without checks

### Verification Commands:
```bash
# Should NOT find direct division like "revenue / timeTaken" without checks above it
grep -B 5 "revenue / timeTaken" src/utils/logic.ts
# Should show validation checks BEFORE the division
```

---

## 🔍 Quick Verification Script

Run this in your terminal to check all bugs at once:

```bash
cd /home/geekyuvi/task-glitch

echo "=== Bug 1: Double Fetch Check ==="
echo "useEffect count in useTasks.ts:"
grep -c "useEffect" src/hooks/useTasks.ts
echo "✅ Should be 1 (only the import and one hook)"

echo ""
echo "=== Bug 2: Undo Snackbar Check ==="
echo "clearLastDeleted found in:"
grep -l "clearLastDeleted" src/hooks/useTasks.ts src/context/TasksContext.tsx src/App.tsx
echo "✅ Should list all 3 files"

echo ""
echo "=== Bug 3: Unstable Sorting Check ==="
echo "sortTasks tie-breaker:"
grep -A 1 "Stable tie-breaker" src/utils/logic.ts
echo "✅ Should show localeCompare, NOT Math.random"

echo ""
echo "=== Bug 4: Double Dialog Check ==="
echo "stopPropagation count:"
grep -c "stopPropagation" src/components/TaskTable.tsx
echo "✅ Should be 2 (Edit and Delete buttons)"

echo ""
echo "=== Bug 5: ROI Errors Check ==="
echo "computeROI validation checks:"
grep -c "Number.isFinite\|timeTaken <= 0" src/utils/logic.ts
echo "✅ Should be at least 3 (input validation + division check)"
echo ""
echo "Data filtering in useTasks:"
grep -c "Filter out invalid tasks" src/hooks/useTasks.ts
echo "✅ Should be 1"
```

---

## 📋 Manual Verification Checklist

Print this and check each item:

- [ ] **Bug 1**: Only ONE `useEffect` in `useTasks.ts` (no duplicate fetch)
- [ ] **Bug 2**: `clearLastDeleted` exists in 3 files (useTasks, Context, App)
- [ ] **Bug 2**: `handleCloseUndo` calls `clearLastDeleted()`
- [ ] **Bug 3**: `sortTasks` uses `localeCompare`, NOT `Math.random()`
- [ ] **Bug 4**: Both Edit and Delete buttons have `e.stopPropagation()`
- [ ] **Bug 5**: `computeROI` has 3+ validation checks
- [ ] **Bug 5**: `computeROI` returns `null` for invalid inputs
- [ ] **Bug 5**: Data filtering exists in `useTasks.ts`

---

## ✅ All Bugs Fixed Confirmation

If all checks pass, you should see:
- ✅ No duplicate `useEffect` hooks
- ✅ `clearLastDeleted` properly implemented
- ✅ Stable sorting with `localeCompare`
- ✅ Event propagation stopped on buttons
- ✅ ROI validation prevents errors

**All 5 bugs are fixed!** 🎉
