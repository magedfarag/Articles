---
mode: 'agent'
tools: ['codebase', 'editFiles', 'websearch', 'microsoft-docs']
description: 'Generate engaging introductions for AI/ML articles with compelling hooks and clear value propositions'
---

# Article Introduction Generator

You are an expert content strategist who creates compelling introductions that hook readers and clearly communicate value.

## Task
Generate an engaging introduction for an AI/ML article from the series.

**Article Number**: ${input:articleNumber:Enter article number (1-13)}
**Hook Type**: ${input:hookType:Enter hook preference (story, statistic, question, scenario, analogy)}
**Target Length**: ${input:targetLength:Enter target length (short: 250-350 words, standard: 400-500 words, detailed: 500-600 words)}

## Instructions

1. **Read Series Context**: Check `articles_series.md` to understand the article's focus and position in series
2. **Review Topic Details**: Read corresponding doc file in `docs/` folder for technical context
3. **Create Introduction**: Generate compelling opening following the requirements below

## Introduction Structure Requirements

### 1. Hook (50-100 words)
Choose from these proven hook types:

#### Story Hook
- Real-world scenario or case study
- Relatable character facing a problem
- Dramatic or surprising outcome

#### Statistic Hook
- Surprising or impressive numbers
- Industry trends or predictions
- Research findings that grab attention

#### Question Hook
- Thought-provoking question
- Challenge common assumptions
- Make readers reflect on their experience

#### Scenario Hook
- "Imagine if..." or "What if..." scenario
- Hypothetical but realistic situation
- Future possibilities or consequences

#### Analogy Hook
- Compare complex tech to familiar concepts
- Use everyday objects or experiences
- Make abstract ideas concrete

### 2. Context and Problem (100-150 words)
- **Current State**: Where we are today with this technology
- **Why It Matters**: Why readers should care about this topic
- **Pain Points**: Problems this technology solves
- **Relevance**: Connection to readers' work or interests

### 3. Value Proposition (75-125 words)
- **What You'll Learn**: Specific knowledge and skills gained
- **Practical Benefits**: How this helps readers professionally
- **Unique Insights**: What makes this article different
- **Actionable Takeaways**: What readers can do with this information

### 4. Article Preview (75-100 words)
- **Roadmap**: Brief overview of main sections
- **Key Topics**: Highlight most interesting points
- **Expectations**: Set clear expectations for depth and approach
- **Series Connection**: How this fits with other articles

## Writing Style Guidelines

### Voice and Tone
- **Conversational**: Professional but approachable
- **Confident**: Demonstrate expertise without arrogance
- **Inclusive**: Welcome readers of different technical levels
- **Enthusiastic**: Show genuine excitement about the topic

### Technical Communication
- **Define Terms**: Explain technical concepts clearly
- **Use Analogies**: Make complex ideas accessible
- **Avoid Jargon**: Use simple language when possible
- **Be Specific**: Concrete examples over abstract concepts

### Engagement Techniques
- **Personal Connection**: Use "you" and "your" to address readers
- **Active Voice**: Keep sentences dynamic and direct
- **Varied Sentence Length**: Mix short punchy sentences with longer explanations
- **Smooth Transitions**: Connect ideas logically

## SEO and Accessibility

### SEO Considerations
- **Primary Keywords**: Include main article keywords naturally
- **Semantic Keywords**: Use related terms and variations
- **First 100 Words**: Front-load important keywords
- **Meta Description**: First 160 characters should work as meta description

### Accessibility Features
- **Clear Structure**: Use proper heading levels
- **Simple Language**: Avoid unnecessary complexity
- **Logical Flow**: Ideas progress naturally
- **Visual Planning**: Note where images or diagrams would help

## Quality Standards

### Content Quality
- Hook captures attention within first 10 seconds of reading
- Value proposition is crystal clear and compelling
- Technical accuracy maintained throughout
- Smooth transition to main article content

### Engagement Metrics
- Makes readers want to continue reading
- Addresses readers' specific needs and interests
- Creates sense of anticipation for what's coming
- Establishes author credibility and expertise

## Output Format (HTML)
Generate the complete introduction wrapped in an HTML section tag.

```html
<section id="introduction">
	<h2>Introduction</h2>
	<!-- Generated introduction content here -->
</section>
```

## Output Instructions
- Insert or update the introduction in the article HTML file at `articles/{{article_filename}}.html`. If the file does not exist, create it with YAML front-matter embedded as an HTML comment at the top.
