#!/bin/bash

# AI Workflow Builder - Local Development Setup Script
# =====================================================

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
PORT=8000
PROJECT_NAME="AI Workflow Builder"
MAIN_FILE="fully_functional_ai_workflow_builder.html"
TEST_FILE="workflow_test_suite.html"
SAMPLE_FILE="sample_business_report.txt"

# Print banner
echo -e "${BLUE}"
echo "======================================================="
echo "           🤖 AI Workflow Builder Setup 🤖"
echo "======================================================="
echo -e "${NC}"

# Function to print status messages
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Python is available
check_python() {
    if command -v python3 &> /dev/null; then
        PYTHON_CMD="python3"
        print_status "✅ Python3 found: $(python3 --version)"
    elif command -v python &> /dev/null; then
        PYTHON_CMD="python"
        print_status "✅ Python found: $(python --version)"
    else
        print_error "❌ Python not found. Please install Python 3.x"
        print_status "   Visit: https://www.python.org/downloads/"
        exit 1
    fi
}

# Check if curl is available
check_curl() {
    if ! command -v curl &> /dev/null; then
        print_warning "⚠️  curl not found. Some features may not work properly."
    fi
}

# Check file existence
check_files() {
    print_status "Checking required files..."
    
    if [ -f "$MAIN_FILE" ]; then
        print_status "✅ Main file found: $MAIN_FILE ($(wc -l < "$MAIN_FILE") lines)"
    else
        print_error "❌ Main file not found: $MAIN_FILE"
        exit 1
    fi
    
    if [ -f "$TEST_FILE" ]; then
        print_status "✅ Test file found: $TEST_FILE"
    else
        print_warning "⚠️  Test file not found: $TEST_FILE"
    fi
    
    if [ -f "$SAMPLE_FILE" ]; then
        print_status "✅ Sample data found: $SAMPLE_FILE"
    else
        print_warning "⚠️  Sample data not found: $SAMPLE_FILE"
    fi
}

# Start development server
start_server() {
    print_status "Starting development server on port $PORT..."
    
    # Kill any existing server on this port
    if lsof -ti:$PORT > /dev/null 2>&1; then
        print_warning "Port $PORT is already in use. Killing existing process..."
        kill -9 $(lsof -ti:$PORT) 2>/dev/null || true
        sleep 2
    fi
    
    # Start the server
    print_status "🚀 Starting server..."
    
    # Check if server is already running
    if [ ! -z "$SERVER_PID" ]; then
        kill $SERVER_PID 2>/dev/null || true
    fi
    
    # Start server in background
    if [ -f "$MAIN_FILE" ]; then
        nohup $PYTHON_CMD -m http.server $PORT > server.log 2>&1 &
        SERVER_PID=$!
        echo $SERVER_PID > server.pid
        print_status "✅ Server started with PID: $SERVER_PID"
    else
        print_error "Cannot start server: $MAIN_FILE not found"
        exit 1
    fi
    
    # Wait for server to start
    sleep 3
    
    # Check if server is running
    if curl -s http://localhost:$PORT > /dev/null; then
        print_status "✅ Server is running at http://localhost:$PORT"
    else
        print_error "❌ Failed to start server"
        exit 1
    fi
}

# Open browser
open_browser() {
    local url=$1
    
    print_status "Opening browser..."
    
    # Try different browsers
    if command -v xdg-open &> /dev/null; then
        # Linux
        xdg-open "$url" 2>/dev/null &
        print_status "✅ Browser opened with xdg-open"
    elif command -v open &> /dev/null; then
        # macOS
        open "$url" 2>/dev/null &
        print_status "✅ Browser opened with open"
    elif command -v start &> /dev/null; then
        # Windows (Git Bash, etc.)
        start "$url" 2>/dev/null &
        print_status "✅ Browser opened with start"
    else
        print_warning "⚠️  Could not auto-open browser. Please manually visit:"
        print_status "   $url"
    fi
}

# Print help information
print_help() {
    echo -e "\n${BLUE}🎯 Quick Start Guide${NC}"
    echo "====================="
    echo ""
    echo "📱 Access Points:"
    echo "   • Main System: http://localhost:$PORT/$MAIN_FILE"
    echo "   • Test Suite: http://localhost:$PORT/$TEST_FILE"
    echo ""
    echo "🧪 Testing Workflow:"
    echo "   1. Open the main system in your browser"
    echo "   2. Drag nodes: PDF Reader → Text Splitter → AI Provider"
    echo "   3. Connect nodes (output → input ports)"
    echo "   4. Upload $SAMPLE_FILE to PDF Reader"
    echo "   5. Add OpenAI API key to AI Provider"
    echo "   6. Click 'Execute Workflow'"
    echo ""
    echo "🤖 Local AI Setup (Optional):"
    echo "   • Install Ollama: https://ollama.ai"
    echo "   • Start Ollama: ollama serve"
    echo "   • In AI Provider: Select 'Ollama (Local)'"
    echo ""
    echo "⚡ Commands:"
    echo "   • Start: $0 start"
    echo "   • Stop:  $0 stop"
    echo "   • Restart: $0 restart"
    echo "   • Status: $0 status"
    echo ""
}

# Check server status
check_status() {
    if [ -f "server.pid" ]; then
        local pid=$(cat server.pid)
        if kill -0 $pid 2>/dev/null; then
            print_status "✅ Server is running (PID: $pid)"
            print_status "📍 Main System: http://localhost:$PORT/$MAIN_FILE"
            if [ -f "$TEST_FILE" ]; then
                print_status "🧪 Test Suite: http://localhost:$PORT/$TEST_FILE"
            fi
        else
            print_warning "⚠️  Server PID file exists but process is not running"
            rm -f server.pid
        fi
    else
        print_warning "⚠️  Server is not running"
    fi
}

# Stop server
stop_server() {
    if [ -f "server.pid" ]; then
        local pid=$(cat server.pid)
        if kill -0 $pid 2>/dev/null; then
            kill $pid 2>/dev/null
            sleep 2
            if kill -0 $pid 2>/dev/null; then
                kill -9 $pid 2>/dev/null
            fi
            rm -f server.pid
            print_status "✅ Server stopped"
        else
            print_warning "⚠️  Server process not found"
            rm -f server.pid
        fi
    else
        print_warning "⚠️  No server PID file found"
    fi
}

# Main setup function
main_setup() {
    check_python
    check_curl
    check_files
    
    echo ""
    print_status "Starting setup process..."
    
    # Start server
    start_server
    
    echo ""
    print_help
    
    # Open main application
    open_browser "http://localhost:$PORT/$MAIN_FILE"
    
    echo ""
    print_status "🎉 Setup complete! Happy coding!"
    echo ""
}

# Handle command line arguments
case "${1:-start}" in
    "start")
        main_setup
        ;;
    "stop")
        stop_server
        ;;
    "restart")
        stop_server
        sleep 2
        main_setup
        ;;
    "status")
        check_status
        ;;
    "help"|"-h"|"--help")
        print_help
        ;;
    *)
        print_error "Unknown command: $1"
        echo "Use: $0 {start|stop|restart|status|help}"
        exit 1
        ;;
esac