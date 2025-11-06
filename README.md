# 🤖 AI Workflow Builder

> **Fully Functional AI Workflow Automation Platform** with n8n-inspired visual interface

[![Status](https://img.shields.io/badge/Status-Production%20Ready-green.svg)]()[![Features](https://img.shields.io/badge/Features-12%2B%20AI%20Nodes-blue.svg)]()[![License](https://img.shields.io/badge/License-MIT-yellow.svg)]()

## 🎯 **Two Implementations Available**

This repository contains **two fully functional implementations**:

1. **🌐 HTML Version** (Recommended for Quick Start)
   - Pure HTML/JavaScript - no build process
   - Real document processing, AI integration, computer vision
   - Ready to use immediately
   - File: `fully_functional_ai_workflow_builder.html`

2. **⚛️ React Version** (Advanced Development)
   - Modern React/TypeScript/Vite stack
   - Extensible component architecture
   - For custom development and deployment
   - Source in `/src/` directory

![AI Workflow Builder](https://via.placeholder.com/800x400/3b82f6/ffffff?text=AI+Workflow+Builder)

## ✨ **What is this?**

A **production-ready AI workflow automation platform** that combines visual node-based workflows with real AI processing capabilities. No more mock implementations - this system provides actual document processing, AI integration, and computer vision features.

### 🎯 **Key Features**

| Feature Category | Capabilities |
|------------------|--------------|
| **📄 Document Processing** | PDF extraction, DOCX parsing, CSV processing |
| **🤖 AI Integration** | OpenAI GPT-4, Ollama local AI, Claude, Hugging Face |
| **👁️ Computer Vision** | YOLO object detection, OCR text extraction |
| **🔍 RAG Pipeline** | Real embeddings, semantic search, source tracking |
| **🎨 Visual Interface** | Drag-and-drop nodes, SVG connections, real-time monitoring |
| **⚡ Control Flow** | Conditions, loops, error handling |

## 🚀 **Quick Start (HTML Version - Recommended)**

### **Option 1: Using Setup Scripts**

**Linux/macOS:**
```bash
# Quick setup
chmod +x setup.sh
./setup.sh

# Or run directly
bash setup.sh
```

**Windows:**
```cmd
setup.bat
```

### **Option 2: Using NPM Scripts**

```bash
# Start the workflow builder
npm run workflow

# Open in browser automatically
npm run workflow:open

# Run test suite
npm run workflow:test
```

### **Option 3: Manual Setup**

```bash
# Start the development server
python3 -m http.server 8000

# Open in browser
open http://localhost:8000/fully_functional_ai_workflow_builder.html
```

## 🧪 **Testing Your Setup**

### **1. Basic Functionality Test**
1. Open: `http://localhost:8000/fully_functional_ai_workflow_builder.html`
2. Check that all node types appear in the left sidebar
3. Drag a node to the canvas
4. Test drag-and-drop functionality

### **2. Complete RAG Workflow Test**
1. **Create Workflow:**
   - Drag: PDF Reader → Text Splitter → AI Provider
   - Connect: Output port → Input port (click ports to connect)

2. **Configure Nodes:**
   - **PDF Reader:** Upload `sample_business_report.txt`
   - **Text Splitter:** Default settings (chunk size: 800)
   - **AI Provider:** Add your OpenAI API key

3. **Execute:**
   - Click "Execute Workflow"
   - Watch real-time execution logs
   - See actual processing results

### **3. Local AI Test (Optional)**
```bash
# Install Ollama
curl -fsSL https://ollama.ai/install.sh | sh

# Start Ollama
ollama serve

# In AI Provider node, select "Ollama (Local)"
# Execute workflow - should work without API key!
```

## 🔧 **Advanced Development (React Version)**

### Prerequisites
- Node.js 16+ 
- npm, yarn, or pnpm

### Installation

1. **Install dependencies**
   ```bash
   npm install
   ```

2. **Start development server**
   ```bash
   npm run dev
   ```

3. **Build for production**
   ```bash
   npm run build
   ```

2. **Install dependencies**
   ```bash
   npm install
   # or
   yarn install
   # or
   pnpm install
   ```

3. **Start development server**
   ```bash
   npm run dev
   # or
   yarn dev
   # or
   pnpm dev
   ```

4. **Open your browser**
   Navigate to `http://localhost:3000`

### Build for Production

```bash
npm run build
npm run preview
```

## 📁 Project Structure

```
src/
├── components/          # React components
│   ├── Canvas.tsx       # Main workflow canvas
│   ├── Header.tsx       # Application header
│   ├── Node.tsx         # Individual node component
│   ├── NodePalette.tsx  # Node type library
│   ├── PropertiesPanel.tsx # Node configuration
│   ├── ExecutionPanel.tsx  # Workflow execution
│   ├── ConnectionLine.tsx  # SVG connection lines
│   └── Toast.tsx        # Notification system
├── hooks/              # Custom React hooks
├── services/           # API and external services
├── store/              # Zustand state management
│   └── workflowStore.ts # Main workflow state
├── types/              # TypeScript definitions
│   └── workflow.ts     # Workflow data types
├── utils/              # Utility functions
│   ├── cn.ts          # Class name utilities
│   ├── validation.ts  # Workflow validation
│   ├── execution.ts   # Workflow execution engine
│   └── helpers.ts     # General utilities
├── styles/             # CSS styles
│   └── globals.css    # Global styles with Tailwind
└── App.tsx            # Main application component
```

## 🏗️ Architecture

### State Management
- **Zustand** for lightweight state management
- Centralized workflow state with persistence
- Auto-save functionality with debouncing
- Undo/redo with 50-step history

### Component Architecture
- **Functional Components**: Modern React with hooks
- **TypeScript**: Full type safety throughout
- **Tailwind CSS**: Utility-first styling
- **Component Composition**: Modular, reusable components

### Node System
- **Type-Safe Nodes**: Strongly typed node definitions
- **Extensible**: Easy to add new node types
- **Configurable**: Dynamic property panels
- **Connection Validation**: Automatic connection checking

## 🎯 Node Types

### Triggers
- **Webhook Trigger**: HTTP endpoint for workflow activation

### Inputs
- **Text Input**: Single/multi-line text input
- **Number Input**: Numeric input with validation

### AI Models
- **OpenAI Chat**: GPT-3.5/GPT-4 integration
- **Embeddings**: Text embedding generation

### Actions
- **HTTP Request**: REST API calls
- **Send Email**: Email notifications

### Control Flow
- **If Condition**: Conditional branching
- **Loop**: For/while loop execution

## 🔧 Development

### Adding New Node Types

1. **Define Node Type** (in `src/types/workflow.ts`):
   ```typescript
   {
     id: 'custom-node',
     name: 'Custom Node',
     category: 'action',
     icon: '🔧',
     description: 'Custom functionality',
     defaultConfig: { /* default settings */ },
     inputs: [/* input ports */],
     outputs: [/* output ports */]
   }
   ```

2. **Add Execution Logic** (in `src/utils/execution.ts`):
   ```typescript
   case 'custom-node':
     return handleCustomNode(node, inputs);
   ```

3. **Update Node Palette** (automatically included)

### Custom Execution Logic

```typescript
async function handleCustomNode(node: Node, inputs: { [key: string]: any }): Promise<any> {
  // Your custom logic here
  return { result: 'success' };
}
```

## 🧪 Testing

```bash
# Run linting
npm run lint

# Type checking
npm run type-check

# Build verification
npm run build
```

## 📊 Features in Detail

### Workflow Validation
- **Circular Dependency Detection**: Prevents infinite loops
- **Missing Required Inputs**: Validates node connections
- **Orphaned Nodes**: Identifies unconnected nodes
- **Type Checking**: Validates data type compatibility

### Execution Engine
- **Topological Sorting**: Ensures proper execution order
- **Node Status Tracking**: Real-time execution progress
- **Error Handling**: Graceful error management
- **Performance Metrics**: Execution timing and logs

### Persistence
- **Local Storage**: Auto-save every 2 seconds
- **Export/Import**: JSON-based workflow sharing
- **Version History**: Undo/redo with state snapshots
- **Cross-tab Sync**: Real-time state synchronization

## 🎨 UI Components

### Canvas
- **Infinite Canvas**: Unlimited workflow space
- **Grid System**: Snap-to-grid positioning
- **Zoom Controls**: 25% to 200% zoom levels
- **Pan Navigation**: Drag to navigate large workflows

### Node Components
- **Visual Status**: Executing, completed, error states
- **Port System**: Input/output connection points
- **Context Menu**: Quick actions (delete, duplicate, config)
- **Drag & Drop**: Smooth node repositioning

### Panels
- **Node Palette**: Categorized node library
- **Properties Panel**: Dynamic configuration forms
- **Execution Panel**: Real-time execution status
- **Header Toolbar**: Quick access to common actions

## 🚀 Performance

- **Optimized Rendering**: Efficient React rendering
- **Virtualized Lists**: Large workflow support
- **Debounced Updates**: Smooth UI interactions
- **Memory Management**: Efficient state handling

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

- **Documentation**: Check the inline code comments
- **Examples**: Load example workflows from the header
- **Issues**: Report bugs via GitHub issues
- **Discussions**: Use GitHub discussions for questions

## 🗺️ Roadmap

- [ ] **Backend Integration**: Real API connections
- [ ] **Team Collaboration**: Multi-user workflows
- [ ] **Version Control**: Advanced workflow versioning
- [ ] **Templates Marketplace**: Shared workflow templates
- [ ] **Advanced Analytics**: Execution metrics and insights
- [ ] **Plugin System**: Extensible node architecture

## 🏆 Acknowledgments

- **React Team** - Amazing framework
- **Vite** - Lightning-fast build tool
- **Tailwind CSS** - Beautiful styling system
- **Lucide Icons** - Comprehensive icon library
- **Zustand** - Simple state management
- **TypeScript** - Type safety and developer experience

---

Built with ❤️ by the AI Workflow Builder team