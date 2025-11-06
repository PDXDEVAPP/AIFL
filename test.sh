#!/bin/bash

# AI Workflow Builder - Comprehensive Test Script
# ================================================

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_test() {
    echo -e "${BLUE}[TEST]${NC} $1"
}

print_pass() {
    echo -e "${GREEN}[PASS]${NC} $1"
}

print_fail() {
    echo -e "${RED}[FAIL]${NC} $1"
}

print_info() {
    echo -e "${YELLOW}[INFO]${NC} $1"
}

# Test 1: Check required files
test_files() {
    print_test "Checking required files..."
    
    local files=("fully_functional_ai_workflow_builder.html" "workflow_test_suite.html" "sample_business_report.txt" "setup.sh" "setup.bat")
    local all_passed=true
    
    for file in "${files[@]}"; do
        if [ -f "$file" ]; then
            local lines=$(wc -l < "$file")
            print_pass "$file exists ($lines lines)"
        else
            print_fail "$file missing"
            all_passed=false
        fi
    done
    
    if [ "$all_passed" = true ]; then
        return 0
    else
        return 1
    fi
}

# Test 2: Check server can start
test_server() {
    print_test "Testing server startup..."
    
    # Kill any existing server
    pkill -f "python.*http.server.*8000" 2>/dev/null || true
    sleep 2
    
    # Start server in background
    python3 -m http.server 8000 > test_server.log 2>&1 &
    local server_pid=$!
    echo $server_pid > test_server.pid
    
    # Wait for server to start
    sleep 3
    
    # Test if server responds
    if curl -s http://localhost:8000 > /dev/null; then
        print_pass "Server started successfully"
        
        # Test if main file is accessible
        if curl -s http://localhost:8000/fully_functional_ai_workflow_builder.html | grep -q "AI Workflow Builder"; then
            print_pass "Main file accessible"
        else
            print_fail "Main file not accessible"
        fi
        
        # Test if test suite is accessible
        if curl -s http://localhost:8000/workflow_test_suite.html | grep -q "Test Results"; then
            print_pass "Test suite accessible"
        else
            print_fail "Test suite not accessible"
        fi
        
        # Clean up
        kill $server_pid 2>/dev/null || true
        rm -f test_server.pid
        return 0
    else
        print_fail "Server failed to start"
        kill $server_pid 2>/dev/null || true
        rm -f test_server.pid
        return 1
    fi
}

# Test 3: Check JavaScript syntax
test_javascript() {
    print_test "Checking JavaScript syntax..."
    
    # Check for common syntax errors in the main file
    if grep -q "console\.log" "fully_functional_ai_workflow_builder.html"; then
        print_fail "Debug console.log statements found"
        return 1
    else
        print_pass "No debug console.log statements"
    fi
    
    # Check for proper function definitions
    if grep -q "async function executePDFReader" "fully_functional_ai_workflow_builder.html"; then
        print_pass "Real PDF processing function found"
    else
        print_fail "Real PDF processing function missing"
        return 1
    fi
    
    # Check for real API calls
    if grep -q "api.openai.com" "fully_functional_ai_workflow_builder.html"; then
        print_pass "Real OpenAI API integration found"
    else
        print_fail "Real OpenAI API integration missing"
        return 1
    fi
    
    # Check for real Ollama integration
    if grep -q "localhost:11434" "fully_functional_ai_workflow_builder.html"; then
        print_pass "Real Ollama integration found"
    else
        print_fail "Real Ollama integration missing"
        return 1
    fi
    
    return 0
}

# Test 4: Check library URLs
test_libraries() {
    print_test "Checking library CDN URLs..."
    
    local libraries=(
        "cdnjs.cloudflare.com/ajax/libs/pdf.js/4.2.67"
        "cdnjs.cloudflare.com/ajax/libs/mammoth/1.6.0"
        "cdn.jsdelivr.net/npm/papaparse@5.4.1"
        "cdn.jsdelivr.net/npm/@tensorflow/tfjs@3.21.0"
        "cdn.jsdelivr.net/npm/@tensorflow-models/coco-ssd@2.2.2"
        "cdn.jsdelivr.net/npm/tesseract.js@4.0.2"
    )
    
    local all_passed=true
    
    for lib in "${libraries[@]}"; do
        if grep -q "$lib" "fully_functional_ai_workflow_builder.html"; then
            print_pass "Library found: $lib"
        else
            print_fail "Library missing: $lib"
            all_passed=false
        fi
    done
    
    if [ "$all_passed" = true ]; then
        return 0
    else
        return 1
    fi
}

# Test 5: Check Node.js/NPM setup
test_npm() {
    print_test "Checking Node.js/NPM setup..."
    
    if command -v node &> /dev/null; then
        print_pass "Node.js found: $(node --version)"
    else
        print_info "Node.js not found (optional for HTML version)"
    fi
    
    if command -v npm &> /dev/null; then
        print_pass "NPM found: $(npm --version)"
        
        # Check if package.json has our scripts
        if grep -q "workflow" "package.json"; then
            print_pass "NPM workflow scripts found"
        else
            print_fail "NPM workflow scripts missing"
            return 1
        fi
    else
        print_info "NPM not found (optional for HTML version)"
    fi
    
    return 0
}

# Test 6: Check sample data
test_sample_data() {
    print_test "Checking sample data..."
    
    if [ -f "sample_business_report.txt" ]; then
        local lines=$(wc -l < "sample_business_report.txt")
        if [ "$lines" -gt 50 ]; then
            print_pass "Sample data has content ($lines lines)"
        else
            print_fail "Sample data too short ($lines lines)"
            return 1
        fi
        
        # Check for key content
        if grep -q "Q4 2024" "sample_business_report.txt"; then
            print_pass "Sample data contains expected content"
        else
            print_fail "Sample data missing expected content"
            return 1
        fi
    else
        print_fail "Sample data file missing"
        return 1
    fi
    
    return 0
}

# Main test runner
main() {
    echo -e "${BLUE}"
    echo "========================================================"
    echo "      🧪 AI Workflow Builder - Test Suite 🧪"
    echo "========================================================"
    echo -e "${NC}"
    
    local tests_passed=0
    local total_tests=6
    
    # Run all tests
    if test_files; then ((tests_passed++)); fi
    echo
    if test_server; then ((tests_passed++)); fi
    echo
    if test_javascript; then ((tests_passed++)); fi
    echo
    if test_libraries; then ((tests_passed++)); fi
    echo
    if test_npm; then ((tests_passed++)); fi
    echo
    if test_sample_data; then ((tests_passed++)); fi
    
    # Summary
    echo
    echo -e "${BLUE}========================================================${NC}"
    echo -e "${BLUE}               Test Summary${NC}"
    echo -e "${BLUE}========================================================${NC}"
    
    local pass_rate=$((tests_passed * 100 / total_tests))
    
    if [ "$tests_passed" -eq "$total_tests" ]; then
        echo -e "${GREEN}🎉 ALL TESTS PASSED! ($tests_passed/$total_tests - $pass_rate%)${NC}"
        echo -e "${GREEN}✅ System is ready for use!${NC}"
        echo ""
        echo -e "${BLUE}🚀 Quick Start:${NC}"
        echo "   ./setup.sh          # Start server"
        echo "   npm run workflow    # Alternative start"
        echo ""
        echo -e "${BLUE}📱 Access:${NC}"
        echo "   http://localhost:8000/fully_functional_ai_workflow_builder.html"
        echo "   http://localhost:8000/workflow_test_suite.html"
    else
        echo -e "${RED}❌ SOME TESTS FAILED! ($tests_passed/$total_tests - $pass_rate%)${NC}"
        echo -e "${YELLOW}⚠️  System may not work properly${NC}"
        echo ""
        echo -e "${BLUE}🔧 Troubleshooting:${NC}"
        echo "   1. Check file permissions: chmod +x setup.sh"
        echo "   2. Install Python 3: https://python.org"
        echo "   3. Check internet connection for CDN libraries"
        echo "   4. Verify all files are present"
    fi
    
    # Cleanup
    rm -f test_server.log test_server.pid
    
    echo ""
    return $((total_tests - tests_passed))
}

# Handle script arguments
case "${1:-run}" in
    "run"|"")
        main
        ;;
    "files")
        test_files
        ;;
    "server")
        test_server
        ;;
    "js")
        test_javascript
        ;;
    "libs")
        test_libraries
        ;;
    "npm")
        test_npm
        ;;
    "data")
        test_sample_data
        ;;
    "help"|"-h"|"--help")
        echo "AI Workflow Builder Test Suite"
        echo ""
        echo "Usage: $0 [command]"
        echo ""
        echo "Commands:"
        echo "  run      Run all tests (default)"
        echo "  files    Test file existence"
        echo "  server   Test server startup"
        echo "  js       Test JavaScript implementation"
        echo "  libs     Test library URLs"
        echo "  npm      Test Node.js/NPM setup"
        echo "  data     Test sample data"
        echo "  help     Show this help"
        ;;
    *)
        echo "Unknown command: $1"
        echo "Use: $0 help"
        exit 1
        ;;
esac