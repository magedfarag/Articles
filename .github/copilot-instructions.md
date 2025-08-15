
# Copilot Instructions – Technical Article Authoring for AI, ML, and LLMs
*Framework for Authoring a Technical Blog Series on AI, Machine Learning, Azure, and Agents*

## Project Purpose

This project is dedicated to authoring a series of engaging, informative, technically rich, easy-to-remember technical articles on AI, machine learning, LLMs, agents, and related topics (including Azure and cloud AI).After authoring they will be published to WordPress blog as a series of posts. The source ideas are in the `docs/` folder as text files. The goal is to:

- Transform idea files in `docs/` into well-structured, memorable articles that is ready to be published to WordPress
- Use reusable prompt files in `.github/prompts/` to standardize and accelerate content creation
- Place per-topic or per-subject authoring instructions in `.github/instructions/` for consistency and quality
- Use custom chat modes in `.github/chatmodes/` for specialized writing, review, or brainstorming workflows

## Authoring Workflow

1. **Source Ideas**: All article ideas and raw content are in the `.github/docs/` folder as `.txt` files. Each file covers a concept, technology, or trend in AI/ML/LLMs/Agents/Azure.
2. **Article Creation**:
   - Group related ideas together in a cohesive narrative suitable for publication, create a corresponding HTML article in the `articles/` folder (e.g., `articles/AI Agents.html`).
   - Articles should be engaging, clear, and easy to remember, using analogies, visuals (e.g., Mermaid diagrams), and practical examples.
   - Each article should include:
     - A memorable summary or key takeaway
     - Visuals or diagrams where helpful
     - Practical use cases or code snippets
     - Links to further reading or related articles
3. **Reusable Prompts**:
   - Store reusable prompt templates in the `prompts/` folder (e.g., `prompts/article-outline.prompt.md`, `prompts/engaging-intro.prompt.md`).
   - Prompts should help generate outlines, introductions, summaries, or code explanations for articles.
4. **Instructions per Topic**:
   - For each major subject (e.g., LLMs, RAG, Azure AI, Agents), create a dedicated instruction file in `instructions/` (e.g., `instructions/llm.instructions.md`).
   - These files should specify:
     - Structure and style guidelines for articles on that topic
     - Key points to cover
     - Common pitfalls to avoid
     - Validation and review checklists
5. **Custom Chat Modes**:
   - Define custom chat modes in the `chatmodes/` folder for:
     - Article brainstorming
     - Technical review
     - Accessibility and clarity checks
   - Each chat mode should describe its purpose, workflow, and any special prompt instructions.

## Folder Structure

```
articles/         # Final HTML articles (one per topic)
docs/             # Raw idea and research files (source material)
.github/prompts/          # Reusable prompt templates for content generation
.github/instructions/     # Per-topic authoring instructions and checklists
.github/chatmodes/        # Custom chat modes for writing, review, and brainstorming
```

## Article Authoring Principles

- **Engagement**: Use storytelling, analogies, and visuals to make complex topics memorable
- **Clarity**: Write in simple, direct language; avoid jargon unless defined
- **Diagrams**: Use diagrams and code snippets to illustrate concepts
- **Flow**: Follow a logical flow from introduction to conclusion, with clear headings and sections
- **Structure**: Use clear headings, bullet points, and diagrams
- **Reusability**: Leverage prompt templates and instructions for consistency
- **Accessibility**: Ensure articles are easy to follow for a broad technical audience
- **Validation**: Each article should be reviewed for accuracy, clarity, and engagement
- **SEO Optimization**: Use relevant keywords and metadata to enhance discoverability
- **Order**: Order articles logically, building from foundational concepts to advanced topics

## Authoring Methodology
### 1. Define Goal & Audience
Identify the article's purpose and target audience. Tailor content depth, terminology, and examples to their needs.
### 2. Research & Gather Information
Conduct thorough research on Azure, AI, and ML topics. Use reputable sources, official documentation, and community insights to gather accurate information.
### 3. Outline Structure
Create a detailed outline based on the research. Organize main points, subpoints, and supporting details logically.
### 4. Draft Content
Write the first draft based on the outline. Focus on clarity, conciseness, and technical accuracy. Use simple sentences and avoid jargon.
### 5. Peer & Technical Review
Solicit feedback from peers and subject matter experts. Incorporate their insights to improve the article's quality.
### 6. Editing & Revising
Edit the draft for grammar, style, and tone. Use tools like Hemingway or Grammarly to enhance clarity and readability.
### 7. Visual & Code Enhancements
Integrate diagrams, charts, and code snippets to illustrate complex concepts. Ensure visual elements are well-designed and enhance understanding.
### 8. SEO & Accessibility Optimization
Optimize the article for search engines by incorporating relevant keywords, meta descriptions, and alt text for images. Ensure the content is accessible to all users, including those with disabilities.
### 9. Approval & Publishing
Secure final approval from stakeholders. Publish the article on the chosen platform, ensuring it adheres to the established style and formatting guidelines. Regularly update the content as Azure services evolve.
## Key Features of Every Article

1. **Clear Purpose**: Each article should have a well-defined purpose and target audience.
2. **Thorough Research**: Articles must be based on comprehensive research and accurate information.
3. **Engaging Content**: Use storytelling, examples, and visuals to engage readers.
4. **Technical Accuracy**: Ensure all technical content is accurate and up-to-date.
5. **SEO Best Practices**: Incorporate SEO best practices to enhance discoverability.
6. **Accessibility**: Ensure content is accessible to all users, including those with disabilities.


## Example Workflow
1. analyze the txt files in `docs/` for potential article topics.
2. group related ideas into a cohesive narrative.
3. create a markdown file `articles_series.md` with articles series titles and main ideas.
4. use prompts from `prompts/` to generate outlines and introductions.
5. Use a prompt from `prompts/` (e.g., `article-outline.prompt.md`) to generate an outline
6. foreach article in `articles_series.md`, follow the structure in the outline:
   - Start with the article in order
   - gather relevant information from the `docs/` files
   - write the information in the individual article file in `articles/` folder as a base for the final article
   - search for more information online if needed and write it in the article file as well
   - Write an engaging introduction that presents a problem or story
   - Structure the body with clear, logical headings
   - Include sections for technical details, code snippets, and visual aids
   - add diagrams or images where useful (e.g., Mermaid diagrams, online images)
   - End with a conclusion summarizing the key takeaway and providing a call to action or further reading
7. Follow the relevant instruction file from `instructions/` (e.g., `agents.instructions.md`) to draft the article
8. Use chat modes from `chatmodes/` for brainstorming or review as needed
9. Save the final article as HTML in `articles/` (e.g., `AI Agents.html`)

## Success Criteria

- Every idea file in `docs/` is transformed into a high-quality, engaging Markdown article in `articles/`
- All articles follow the structure and style guidelines in their topic’s instruction file
- Prompts and chat modes are reused and improved over time for efficiency and quality
- The project serves as a reference for technical blogging on AI, ML, LLMs, Azure, and agents

---

*This guide defines the workflow and standards for authoring a technical article series on AI, ML, LLMs, and related topics, using reusable prompts, per-topic instructions, and custom chat modes for a modern technical blog.*

---

# WordPress Publishing Compatibility Guidelines

To ensure articles are ready for seamless publishing to WordPress, follow these additional guidelines:

## 1. Markdown and HTML Compatibility
- Use standard Markdown syntax for headings, lists, links, and code blocks.
- For advanced formatting or features not supported by WordPress Markdown plugins, use HTML tags (e.g., for tables or custom blocks).
- Mermaid diagrams are not natively supported in WordPress. Export diagrams as images (PNG/SVG) and embed them using Markdown or HTML `<img>` tags.

## 2. Images and Media
- Use relative image paths during drafting, but update to WordPress media URLs after uploading images to the WordPress Media Library.
- Always provide descriptive alt text for images for accessibility and SEO.
- Ensure images are optimized for web (compressed, appropriate size).

## 3. Front-Matter Metadata
- At the top of each article, include YAML front-matter or a comment block with:
  - `title:`
  - `excerpt:` (short summary)
  - `tags:`
  - `categories:`
  - `date:`
- This metadata helps with WordPress organization and SEO.

## 4. Shortcodes and Embeds
- If using WordPress shortcodes (e.g., `[gallery]`, `[code]`), ensure they are supported by your WordPress setup.
- For code snippets, prefer fenced code blocks (```) or use the WordPress code block in the editor.

## 5. Accessibility and SEO
- Use proper heading levels (`#`, `##`, `###`) for structure.
- Add alt text to all images.
- Use descriptive link text (avoid "click here").
- Ensure color contrast and readable font sizes in diagrams/images.

## 6. Review Before Publishing
- Preview articles in WordPress before publishing to check formatting, images, and embeds.
- Update any links or references as needed for the live site.

By following these steps, your articles will be well-structured, accessible, and ready for WordPress publication.
