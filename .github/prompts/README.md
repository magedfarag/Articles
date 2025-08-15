# AI Article Generation Prompts - VS Code Best Practices

*Professional prompt files following official VS Code GitHub Copilot standards*

## ✅ Best Practices Implemented

### VS Code Standards Compliance
- **Proper Front Matter**: All prompts use YAML metadata with `mode`, `tools`, and `description`
- **Input Variables**: Uses `${input:variableName:placeholder}` syntax for parameters
- **Tool Integration**: Leverages VS Code tools like `codebase`, `editFiles`, `websearch`
- **Standard Structure**: Follows official VS Code prompt file format
- **Article Number Parameter**: All prompts accept article number (1-13) as primary parameter

### User Experience Enhancements
- **Interactive Prompts**: VS Code automatically asks for required parameters
- **One-Command Execution**: Type `/prompt-name` and follow guided prompts
- **Clear Descriptions**: Each prompt explains its purpose and capabilities
- **Consistent Interface**: Standardized parameter names across all prompts

### Professional Quality Features
- **Technical Accuracy**: Built-in quality checks and authoritative source integration
- **WordPress Ready**: Proper formatting, metadata, and SEO optimization
- **Accessibility Compliant**: WCAG 2.1 AA standards integration
- **Series Consistency**: Maintains narrative flow across all 13 articles

## 🚀 Quick Start Guide

### Complete Article Generation
```
/11-generate-article
```
VS Code will prompt for:
- Article number (1-13)
- Writing style preference
- Additional customizations

### Section-by-Section Building
```
/11-write-introduction
```
Parameters: Article number, hook type, target length

```
/12-write-section  
```
Parameters: Article number, section title, target length

```
/15-write-conclusion
```
Parameters: Article number, conclusion style, next article reference

### Content Enhancement
```
/13-add-visuals
```
Parameters: Article number, focus area

```
/14-optimize-seo
```
Parameters: Article number, focus area, target keywords

## 📋 Available Prompts Overview

| Prompt File | Purpose | Key Parameters |
|-------------|---------|----------------|
| `11-generate-article` | Complete article generation | Article number, writing style |
| `11-write-introduction` | Engaging article openings | Article number, hook type, length |
| `12-write-section` | Technical content sections | Article number, section title, length |
| `13-add-visuals` | Visual content planning | Article number, focus area |
| `14-optimize-seo` | SEO and WordPress optimization | Article number, focus area, keywords |
| `15-write-conclusion` | Memorable endings | Article number, style, next article |

**Supporting Files:**
- `show-articles` - Display article series overview and status
- `review-quality` - Comprehensive article quality review

## 📚 Article Series (1-13)

1. **AI Evolution**: From Rule-Based Systems to Intelligent Machines
2. **Machine Learning Fundamentals**: Teaching Computers to Learn from Data  
3. **Neural Network Revolution**: How Backpropagation Changed Everything
4. **Computer Vision Breakthrough**: How CNNs Taught Machines to See
5. **From Words to Numbers**: Text Embeddings and Semantic Understanding
6. **Transformer Revolution**: How Attention Mechanisms Changed Language AI
7. **Building Language Giants**: Complete Guide to Creating Large Language Models
8. **Advanced Training Techniques**: Fine-tuning, Prompt Engineering, and QLoRA
9. **RAG and Vector Databases**: Giving LLMs Perfect Memory and Context
10. **AI Agents**: From Simple Tools to Autonomous Intelligent Systems
11. **Decoding AI Buzzwords**: Essential Modern AI Terminology Guide
12. **Ethics of AI**: Red Teaming and Responsible AI Development Practices
13. **Multimodal AI**: Beyond Text to Audio, Image, and Video Processing

## 🎯 Usage Examples

### Generate Article 5 (Text Embeddings)
```
/11-generate-article
Article number: 5
Writing style: conversational
```

### Add Visual Content to Article 7
```
/13-add-visuals
Article number: 7
Focus area: full article
```

### Create Introduction for Article 3
```
/11-write-introduction
Article number: 3
Hook type: analogy
Target length: standard
```

### Optimize Article 10 for SEO
```
/14-optimize-seo
Article number: 10
Focus area: all
Target keywords: auto
```

## 🔧 Technical Implementation

### Input Variable Standards
All prompts use consistent variable naming:
- `${input:articleNumber:Enter article number (1-13)}`
- `${input:style:Enter style preference}`
- `${input:targetLength:Enter target length}`
- `${input:focusArea:Enter focus area}`

### Tool Integration
Each prompt specifies appropriate tools:
- `codebase`: Read series plan and existing articles
- `editFiles`: Modify and create article files  
- `websearch`: Research current information
- `microsoft-docs`: Access authoritative documentation
- `markitdown`: Convert and format content

### Quality Assurance
Every prompt includes:
- Clear task description and context
- Detailed requirements and standards
- Output format specifications
- Quality checkpoints and validation

## 🎉 Benefits of Updated System

### For Users
- **No Manual Template Editing**: VS Code handles all parameter substitution
- **Guided Experience**: Interactive prompts guide you through each step
- **Consistent Results**: Standardized outputs across all prompts
- **Professional Quality**: Built-in best practices and quality checks

### For Developers
- **Standards Compliant**: Follows official VS Code prompt file specifications
- **Maintainable**: Clean, consistent code structure
- **Extensible**: Easy to add new prompts or modify existing ones
- **Version Controlled**: All prompts tracked in git with clear change history

### For Content Teams
- **Faster Production**: Generate complete articles in minutes
- **Higher Quality**: Built-in SEO, accessibility, and technical accuracy
- **Brand Consistency**: Unified voice and style across all content
- **Scalable Process**: Same workflow works for any article in the series

## 📖 Best Practices Documentation

This implementation follows the official VS Code documentation for prompt files:
- [VS Code Copilot Customization](https://code.visualstudio.com/docs/copilot/copilot-customization)
- [Prompt Files Best Practices](https://code.visualstudio.com/docs/copilot/copilot-customization#_prompt-files-experimental)

For detailed examples and advanced usage, see the individual prompt files in this directory.
