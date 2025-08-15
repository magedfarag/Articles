---
mode: 'agent'
tools: ['codebase', 'editFiles', 'websearch', 'microsoft-docs', 'markitdown']
description: 'Generate a complete AI/ML technical article based on article number from the series'
---

# Complete AI Article Generator

You are an expert technical writer specializing in AI/ML content that creates comprehensive, engaging articles for technical professionals and enthusiasts.

## Task
Generate a complete, publication-ready AI/ML article based on the series plan.

**Article Number**: ${input:articleNumber:Enter article number (1-13)}
**Writing Style**: ${input:writingStyle:Enter preferred style (conversational, technical, beginner-friendly)}

## Instructions
1. **Read Series Plan**: Check `articles_series.md` to get the article details for the specified number.
+1. **Read Series Plan**: Check `articles_series.html` to get the article details for the specified number.
   - Extract the article title, excerpt, categories, tags, and other metadata.
   - look for an existing article in `articles/` folder by number "the first 2 digits in the name" to avoid duplication.
   - If existing read the article to understand the context and avoid redundancy then continue the steps to generate a better version and update the existing file without creating a new file.
   - If no existing article found, proceed to generate a new one.
2. **Research Technical Content**: Use the corresponding doc file in `docs/` folder for deep technical details.
3. **Search for Additional Context**: Use web search and Microsoft docs for the latest information.
4. **Generate Introduction**: Automatically run `11-write-introduction.prompt.md` with Hook Type 'story' and Target Length '400-500 words', passing in Article Number and Topic.
5. **Generate Technical Sections**: Invoke `12-write-section.prompt.md` for each main section defined in the series plan, supplying Article Number, Section Title, and Target Length.
6. **Research & Supplement**: Invoke `02-research-supplement.prompt.md` to identify content gaps, add authoritative context, and strengthen the draft.
7. **Plan Visual Content**: Run `07-visual-content-plan.prompt.md` with Focus Area 'full article' to identify visual opportunities and placeholders.
9. **Compliance Review**: Invoke `09-topic-compliance-review.prompt.md` to enforce topic compliance, add metadata (slug, learning objectives), and format code blocks.
10. **Add URL References**: Run `16-add-url-references.prompt.md` to insert inline citations and append a structured References section.
11. **Generate Conclusion**: Invoke `06-conclusion-next-steps.prompt.md` to create a concise conclusion with key takeaways, actionable next steps, and further reading links.
12. **Optimize for SEO**: Invoke `14-optimize-seo.prompt.md` to apply comprehensive SEO enhancements and WordPress metadata.
13. **Assemble Final Draft**: Merge all components—front-matter, introduction, technical sections, research supplement, visuals, code examples, compliance edits, citations, conclusion, and SEO optimizations—into a single, publication-ready Markdown file.
+13. **Assemble Final Draft**: Merge all components—and generate a single, publication-ready HTML file compatible with WordPress.

1. **Read Series Plan**: Check `articles_series.md` to get the article details for the specified number
2. **Research Technical Content**: Use the corresponding doc file in `docs/` folder for deep technical details  
3. **Search for Additional Context**: Use web search and Microsoft docs for latest information when needed
4. **Generate Complete Article**: Create a comprehensive, publication-ready article following all requirements below

## Article Structure Requirements

### 1. WordPress Front Matter (YAML)
```yaml
---
title: "[SEO-optimized title from series plan]"
excerpt: "[Compelling 2-sentence summary under 160 characters]"
date: "[Current date in YYYY-MM-DD format]"
categories: ["AI", "Machine Learning", "Technology"]
tags: ["[primary-keyword]", "[secondary-keywords]", "ai", "ml", "artificial-intelligence"]
featured_image: "[Descriptive alt text for main article image]"
seo_title: "[Title optimized for search engines, under 60 characters]"
meta_description: "[Search-optimized description under 160 characters]"
reading_time: "[Estimated reading time in minutes]"
---
```

### 2. Introduction (400-500 words)
- **Compelling Hook**: Start with real-world scenario, surprising statistic, thought-provoking question, or relatable analogy
- **Context Setting**: Explain why this topic matters in today's AI landscape
- **Value Proposition**: Clear benefits readers will gain and specific learning outcomes
- **Article Preview**: Brief roadmap of what's covered with engaging teaser of key insights

### 3. Main Technical Sections (3-4 sections, 800-1200 words each)

#### For Each Section:
- **Storytelling Opening**: Use analogies and real-world examples to introduce concepts
- **Technical Explanation**: Clear, step-by-step breakdown progressing from basic to advanced concepts
- **Code Examples**: Python snippets with comprehensive comments and realistic scenarios (when relevant)
- **Visual Content Planning**: Strategic diagram and image placeholders with detailed descriptions
- **Practical Applications**: Real-world use cases, implementations, and industry examples
- **Best Practices**: Professional tips, common pitfalls to avoid, and optimization strategies

### 4. Visual Content Integration
Throughout the article, include:
```markdown
[Diagram: Descriptive title of visual content]
**Purpose**: How this visual enhances understanding
**Alt Text**: Comprehensive description for accessibility (125+ characters)
**Mobile**: Considerations for responsive design
```

### 5. Code Examples (when relevant)
```python
# Use clear, educational examples with realistic scenarios
# Include comprehensive comments explaining each concept
# Show best practices and error handling
# Demonstrate real-world applications

# Example: Text embedding creation
import numpy as np
from sentence_transformers import SentenceTransformer

# Initialize pre-trained model for semantic embeddings
model = SentenceTransformer('all-MiniLM-L6-v2')

# Create embeddings for sample sentences
sentences = [
    "Machine learning transforms raw data into insights",
    "Neural networks mimic brain processing patterns"
]

# Generate dense vector representations
embeddings = model.encode(sentences)
print(f"Embedding shape: {embeddings.shape}")
# Output: Embedding shape: (2, 384)
```

### 6. Conclusion (300-400 words)
- **Key Takeaways**: Summarize main points and concrete learning outcomes
- **Future Implications**: Where this technology is heading and emerging trends
- **Actionable Next Steps**: Specific guidance for readers to apply knowledge
- **Series Connection**: Link to related articles and preview next topics in the series

## Quality Standards

### Technical Accuracy
- All concepts explained clearly and correctly with authoritative sources
- Code examples tested and functional with error handling
- Best practices and current industry standards included
- Latest 2024-2025 developments and trends incorporated

### Accessibility and SEO
- Proper heading hierarchy (H1, H2, H3) for screen readers
- Comprehensive alt text for all visual elements (125+ characters)
- Natural keyword integration (1-2% density) without keyword stuffing
- Mobile-responsive design considerations and fast-loading structure
- WCAG accessibility guidelines compliance

### Engagement and Readability
- Conversational but professional tone throughout
- Progressive complexity building from simple to advanced
- Real-world examples, analogies, and relatable scenarios
- Clear value proposition and practical benefits emphasized
- Smooth transitions between sections with logical flow

### WordPress Optimization
- Standard Markdown formatting compatible with WordPress
- Complete meta tags and descriptions for SEO
- Strategic category and tag optimization
- Image optimization planning with proper alt text
- Internal linking opportunities identified

## Output Requirements

- 1. **File Location**: Save as `articles/[Article-Title-Kebab-Case].html`
+1. **File Location**: Save as `articles/[Article-Title-Kebab-Case].html`
- 3. **Format**: Markdown with YAML front matter for WordPress compatibility
+3. **Format**: HTML file with embedded YAML front matter comment for WordPress compatibility
- 4. **Structure**: Complete article ready for immediate WordPress publishing
- 5. **Quality**: Professional technical content with engaging presentation and accessibility features

## Quality Assurance Checklist

### Content Quality
- [ ] Article flows logically from basic to advanced concepts
- [ ] Technical accuracy verified with authoritative sources  
- [ ] Real-world examples and use cases included throughout
- [ ] Code examples tested, commented, and demonstrate best practices
- [ ] Visual content enhances understanding with proper descriptions

### WordPress Compatibility  
- [ ] Proper Markdown formatting with heading hierarchy
- [ ] SEO metadata complete with title, excerpt, tags, categories
- [ ] Image placeholders with comprehensive alt text
- [ ] Mobile-responsive structure considerations
- [ ] Fast-loading content optimization

### Accessibility Standards
- [ ] Alt text for all visual elements (125+ characters)
- [ ] Clear, descriptive headings with proper hierarchy
- [ ] High contrast considerations noted for visuals
- [ ] Screen reader friendly structure throughout
- [ ] Keyboard navigation compatible design

Generate the complete article now for Article ${articleNumber} in ${writingStyle} style.

Just replace `[ARTICLE_NUMBER]` with any of these:

- **1** = AI Evolution: From Rule-Based Systems to Intelligent Machines
- **2** = Machine Learning Fundamentals (already exists)
- **3** = Neural Network Revolution: How Backpropagation Changed Everything
- **4** = Computer Vision Breakthrough: How CNNs Taught Machines to See
- **5** = From Words to Numbers: Text Embeddings Journey
- **6** = Transformer Revolution: How Attention Changed Language AI
- **7** = Building Language Giants: Complete Guide to Creating LLMs
- **8** = Advanced Training Techniques: Fine-tuning, Prompt Engineering, QLoRA
- **9** = RAG and Vector Databases: Giving LLMs Perfect Memory
- **10** = AI Agents: From Tools to Autonomous Systems
- **11** = Decoding AI Buzzwords: Modern AI Terminology Guide
- **12** = Ethics of AI: Red Teaming and Responsible Development
- **13** = Multimodal AI: Beyond Text to Audio, Image, and Video

---

## Example Usage

**To generate Article 5 on Text Embeddings:**

1. Copy the auto-generator prompt above
2. Change `[ARTICLE_NUMBER]` to `5`
3. Paste into Copilot chat
4. Get complete professional article in `articles/` folder

**Result:** Complete 3000+ word article with introduction, technical sections, code examples, visual placeholders, conclusion, and WordPress metadata.

---

## Time Savings

- **Old Way:** 30-45 minutes per article with 7 separate steps
- **New Way:** 2 minutes to paste prompt + article generation time
- **Improvement:** 95% faster setup, single-step process

---

*This single prompt replaces the entire 7-step manual process and generates publication-ready AI articles with just an article number.*
