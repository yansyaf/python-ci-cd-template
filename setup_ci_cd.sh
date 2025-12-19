#!/bin/bash

# CI/CD Setup and Test Script
# This script helps you test the CI/CD workflow locally before pushing to GitHub

echo "🔧 CI/CD Local Test Script"
echo "========================="
echo ""

# Check if we're in a git repository
if [ ! -d ".git" ]; then
    echo "⚠️  Not in a git repository. Initializing git..."
    git init
    git add .
    git commit -m "Initial commit with CI/CD setup"
    echo "✅ Git repository initialized"
else
    echo "✅ Already in a git repository"
fi

echo ""
echo "🧪 Running tests..."
echo "-----------------"
python -m unittest test_main.py -v
TEST_RESULT=$?

echo ""
echo "📊 Test Results:"
if [ $TEST_RESULT -eq 0 ]; then
    echo "✅ All tests passed!"
else
    echo "❌ Tests failed!"
    echo "The CI/CD pipeline will fail if these tests are not fixed."
fi

echo ""
echo "🔍 Checking CI/CD configuration..."
echo "--------------------------------"
if [ -f ".github/workflows/python-ci.yml" ]; then
    echo "✅ CI/CD workflow file found"
    echo "   Location: .github/workflows/python-ci.yml"
    echo "   This workflow will run on push to main/master branches"
else
    echo "❌ CI/CD workflow file not found!"
    echo "   Expected: .github/workflows/python-ci.yml"
fi

echo ""
echo "📖 README check..."
echo "-----------------"
if [ -f "README.md" ]; then
    echo "✅ README.md found"
    echo "   Contains CI/CD configuration instructions"
else
    echo "⚠️  README.md not found"
fi

echo ""
echo "🚀 Next Steps:"
echo "=============="
echo "1. Review the README.md file for CI/CD configuration instructions"
echo "2. Add your GitHub remote repository:"
echo "   git remote add origin https://github.com/yourusername/your-repo.git"
echo "3. Push to GitHub:"
echo "   git push -u origin main"
echo "4. Check GitHub Actions tab for workflow runs"
echo ""
echo "💡 Tip: The CI/CD workflow tests against Python 3.8-3.12"
echo "      Make sure your code works on all these versions!"
echo ""

if [ $TEST_RESULT -eq 0 ]; then
    echo "🎉 Ready for CI/CD! All checks passed."
else
    echo "⚠️  Fix the failing tests before pushing to CI/CD"
fi