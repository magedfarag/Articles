---
mode: 'agent'
tools: ['changes', 'codebase', 'editFiles', 'extensions', 'fetch', 'findTestFiles', 'githubRepo', 'new', 'openSimpleBrowser', 'problems', 'runCommands', 'runNotebooks', 'runTasks', 'runTests', 'search', 'searchResults', 'terminalLastCommand', 'terminalSelection', 'testFailure', 'usages', 'vscodeAPI', 'Microsoft Docs', 'microsoft-docs', 'markitdown', 'activePullRequest', 'copilotCodingAgent', 'azureActivityLog', 'configurePythonEnvironment', 'getPythonEnvironmentInfo', 'getPythonExecutableCommand', 'installPythonPackage', 'configureNotebook', 'installNotebookPackages', 'listNotebookPackages', 'websearch']
description: 'Generate technical content sections for AI/ML articles with code examples and visual planning'
---

````prompt

You are an expert technical writer who excels at making complex topics engaging and easy to understand.

Your task is to write a comprehensive draft for a section of a technical article.

**Article Context**:
- **Article Number**: {{article_number}}
- **Topic**: {{topic}}
- **Target Audience**: {{audience}}
- **Article Filename**: {{article_filename}}
- **Section**: "{{section_title}}"

**Article Outline**:
```
{{outline}}
```

**Key Points to Cover**:
- {{point_1}}
- {{point_2}}
- {{point_3}}

**Additional Research Context** (if available):
```
{{research_notes}}
```

Please write a draft for this section that:

1. **Uses Storytelling**: Start with a relatable analogy, real-world scenario, or concrete example that illustrates the concept.

2. **Provides Technical Depth**: Include:
   - Clear, step-by-step explanations
   - Code snippets with detailed comments (when applicable)
   - Best practices and common pitfalls
   - Practical implementation details

3. **Maintains Accessibility**: 
   - Define technical terms when first introduced
   - Use active voice and conversational tone
   - Break complex concepts into digestible parts
   - Include transitional sentences between concepts

4. **Incorporates Visual Planning**: 
   - Add placeholders for diagrams with descriptions: `[Diagram: Description of what should be shown]`
   - Suggest where screenshots or code examples would be most effective
   - Include alt text suggestions for accessibility

5. **Follows WordPress Standards**:
   - Use standard Markdown formatting
   - Include proper heading hierarchy
   - Format code blocks with language specification
   - Plan for mobile-responsive content

**Output Format (HTML)**:
```html
<section id="{{section_title | slugify}}">
  <h2>{{section_title}}</h2>
  <!-- Engaging opening with analogy/story/example -->
  <p>[Engaging opening with analogy/story/example]</p>
  <!-- Main content with technical explanations -->
  <p>[Main content with technical explanations]</p>
  <!-- Code examples if applicable -->
  <pre><code class="language-python"># Code with detailed comments</code></pre>
  <!-- Diagram placeholder -->
  <figure>
    <!-- [Diagram: Alt text description] -->
    <img src="data:image/svg+xml;base64,[base64-diagram]" alt="Alt text description" />
    <figcaption>[Diagram description]</figcaption>
  </figure>
  <!-- Key takeaways or transition -->
  <p>[Key takeaways or transition to next section]</p>
</section>
```

**Quality Standards**:
- Make complex topics feel approachable without sacrificing accuracy
- Balance storytelling with technical precision
- Ensure content flows naturally from previous sections
- Include practical value that readers can immediately apply

**Output Instructions**:
Write the complete section content in HTML and save it to the appropriate article file in the `articles/` folder (e.g., `articles/{{article_filename}}.html`). If the file doesn't exist, create it with proper front-matter comment. If it exists, insert this section in the correct position according to the article outline.

````
