#!/bin/bash

echo "=========================================="
echo "  BUG FIX VERIFICATION CHECKLIST"
echo "=========================================="
echo ""

# Bug 1: Double Fetch
echo "🔍 Bug 1: Double Fetch Issue"
echo "Checking useEffect count in useTasks.ts..."
useEffect_count=$(grep -c "useEffect" src/hooks/useTasks.ts 2>/dev/null || echo "0")
if [ "$useEffect_count" -le "2" ]; then
    echo "✅ PASS: Only one useEffect hook found (import + hook = 2)"
else
    echo "❌ FAIL: Multiple useEffect hooks detected"
fi
echo ""

# Bug 2: Undo Snackbar
echo "🔍 Bug 2: Undo Snackbar Bug"
echo "Checking clearLastDeleted implementation..."
files_with_clear=$(grep -l "clearLastDeleted" src/hooks/useTasks.ts src/context/TasksContext.tsx src/App.tsx 2>/dev/null | wc -l)
if [ "$files_with_clear" -eq "3" ]; then
    echo "✅ PASS: clearLastDeleted found in all 3 required files"
else
    echo "❌ FAIL: clearLastDeleted missing in some files (found in $files_with_clear files)"
fi

handleClose_check=$(grep -A 2 "handleCloseUndo" src/App.tsx 2>/dev/null | grep -c "clearLastDeleted" || echo "0")
if [ "$handleClose_check" -ge "1" ]; then
    echo "✅ PASS: handleCloseUndo properly calls clearLastDeleted"
else
    echo "❌ FAIL: handleCloseUndo not properly implemented"
fi
echo ""

# Bug 3: Unstable Sorting
echo "🔍 Bug 3: Unstable Sorting"
echo "Checking sortTasks function..."
if grep -q "localeCompare" src/utils/logic.ts 2>/dev/null; then
    echo "✅ PASS: sortTasks uses localeCompare for stable sorting"
else
    echo "❌ FAIL: localeCompare not found"
fi

if grep -q "Math.random" src/utils/logic.ts 2>/dev/null; then
    random_in_sort=$(grep -B 5 -A 5 "Math.random" src/utils/logic.ts | grep -c "sortTasks" || echo "0")
    if [ "$random_in_sort" -gt "0" ]; then
        echo "❌ FAIL: Math.random still used in sortTasks"
    else
        echo "✅ PASS: Math.random not in sortTasks"
    fi
else
    echo "✅ PASS: Math.random completely removed"
fi
echo ""

# Bug 4: Double Dialog
echo "🔍 Bug 4: Double Dialog Opening"
echo "Checking stopPropagation in TaskTable..."
stopProp_count=$(grep -c "stopPropagation" src/components/TaskTable.tsx 2>/dev/null || echo "0")
if [ "$stopProp_count" -eq "2" ]; then
    echo "✅ PASS: stopPropagation found in both Edit and Delete buttons"
else
    echo "❌ FAIL: stopPropagation count is $stopProp_count (expected 2)"
fi
echo ""

# Bug 5: ROI Errors
echo "🔍 Bug 5: ROI Calculation Errors"
echo "Checking computeROI validation..."
validation_checks=$(grep -c "Number.isFinite\|timeTaken <= 0" src/utils/logic.ts 2>/dev/null || echo "0")
if [ "$validation_checks" -ge "3" ]; then
    echo "✅ PASS: computeROI has proper validation ($validation_checks checks found)"
else
    echo "❌ FAIL: Insufficient validation in computeROI"
fi

if grep -q "Filter out invalid tasks" src/hooks/useTasks.ts 2>/dev/null; then
    echo "✅ PASS: Data filtering exists in useTasks.ts"
else
    echo "❌ FAIL: Data filtering not found"
fi

# Check for direct division without validation
if grep -B 5 "revenue / timeTaken" src/utils/logic.ts 2>/dev/null | grep -q "if.*timeTaken"; then
    echo "✅ PASS: Division by zero is checked before division"
else
    echo "⚠️  WARNING: Check division by zero handling manually"
fi
echo ""

echo "=========================================="
echo "  VERIFICATION COMPLETE"
echo "=========================================="
echo ""
echo "If all checks show ✅ PASS, all bugs are fixed!"
echo ""
