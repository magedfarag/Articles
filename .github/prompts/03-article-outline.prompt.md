---
mode: 'agent'
tools: ['changes', 'codebase', 'editFiles', 'extensions', 'fetch', 'findTestFiles', 'githubRepo', 'new', 'openSimpleBrowser', 'problems', 'runCommands', 'runNotebooks', 'runTasks', 'runTests', 'search', 'searchResults', 'terminalLastCommand', 'terminalSelection', 'testFailure', 'usages', 'vscodeAPI', 'Microsoft Docs', 'microsoft-docs', 'markitdown', 'activePullRequest', 'copilotCodingAgent', 'azureActivityLog', 'configurePythonEnvironment', 'getPythonEnvironmentInfo', 'getPythonExecutableCommand', 'installPythonPackage', 'configureNotebook', 'installNotebookPackages', 'listNotebookPackages', 'websearch']
description: 'Generate a structured, story-driven outline for AI/ML technical articles'
---

You are an expert technical writer specializing in AI, Machine Learning, and Azure.

Your task is to create a structured, story-driven HTML outline for a technical article in articles_series.html.

**Article Topic**: {{topic}}
**Target Audience**: {{audience}}
**Key Takeaway**: {{takeaway}}

Please generate an HTML-formatted outline that:
1. Starts with a compelling title.
2. Includes an introduction that hooks the reader by presenting a problem or a story.
3. Structures the body with clear, logical headings (e.g., from simple to complex, chronological).
4. Incorporates sections for technical details, code snippets, and visual aids (suggest where a Mermaid diagram or image would be useful; note: for WordPress, diagrams should be exported as images and referenced with alt text).
5. Ends with a conclusion that summarizes the key takeaway and provides a call to action or further reading.

**Ensure the outline follows these principles from `.github/instructions/authoring-methodology.md`:**
- Audience focus: tailor depth and terminology to the reader.
- Story-driven flow: use narrative elements to guide readers.
- Technical depth: include in-depth Azure/AI details and code.
- Visual aids: suggest diagrams, tables, code blocks, and screenshots.
- Accessibility: use clear headings, alt text, and screen-reader-friendly layout.
- SEO: use relevant keywords and natural synonyms.
- References: link to reputable sources for credibility.

**Output Format (HTML)**:
```html
<!-- HTML outline with headings, paragraphs, lists -->
<h1>Title</h1>
<h2>Section Heading</h2>
<p>Description</p>
<ul>
  <li>Point 1</li>
  <li>Point 2</li>
</ul>
```

**WordPress Compatibility Reminders:**
- Use standard HTML headings and lists.
- Export diagrams as images and embed them with base64 data URIs in HTML <img> tags with alt text.
- Include front-matter metadata (title, excerpt, tags, categories, date) at the top of the article.
- Use descriptive link text and proper heading levels for accessibility and SEO.

**Output Instructions**:
Generate the outline and save it as an HTML file in `articles/` folder (e.g., `articles/{{article_filename}}.html`).
