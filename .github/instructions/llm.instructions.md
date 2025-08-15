# LLM Article Authoring Instructions

## Purpose
Provide clear, comprehensive guidelines for writing articles about Large Language Models (LLMs), covering fundamentals, architecture, training, fine-tuning, prompting, and advanced topics.

## Article Structure
1. **Title**: Engaging and descriptive.
2. **Excerpt**: Brief summary (2-3 sentences).
3. **Introduction**: Present the problem and importance of LLMs.
4. **Background & Fundamentals**: Tokenization, embeddings, transformer basics.
5. **Core Architecture**: Explanation of transformer layers, self-attention, position encodings.
6. **Training Paradigms**:
   - Pre-training (self-supervised)
   - Fine-tuning (supervised, LoRA, QLoRA)
   - Prompt engineering techniques
7. **Retrieval & RAG**: Integration with vector databases for Retrieval-Augmented Generation.
8. **Advanced Topics**: Multilingual models, instruction tuning, RLHF.
9. **Practical Examples**: Code snippets using popular frameworks (e.g., Hugging Face Transformers).
10. **Best Practices & Pitfalls**
11. **Conclusion & Next Steps**
12. **References & Further Reading**

## Style Guidelines
- Use concise, plain language; define jargon on first use.
- Write in active voice.
- Use clear headings (`##`, `###`) for structure.
- Include diagrams (Mermaid or exported SVG/PNG).
- Format code with fenced code blocks (```python``` etc.).
- Use bullet lists for clarity.

## Key Points to Cover
- Tokenization and embeddings concepts
- Transformer self-attention mechanism
- Model size vs. performance trade-offs
- Prompt engineering fundamentals
- Fine-tuning methods (LoRA, QLoRA)
- Evaluation metrics (perplexity, accuracy, BLEU)
- Retrieval-Augmented Generation (RAG) pipelines

## Common Pitfalls
- Ignoring context window limitations
- Omitting bias and safety considerations
- Underestimating compute and memory requirements
- Incomplete or untested code examples

## Validation & Review Checklist
Use the Technical Review Checklist from `.github/prompts/review-checklist.prompt.md` to verify:
- Technical accuracy of fundamentals and architecture
- Correctness and readability of code snippets
- Clarity and relevance of diagrams
- Coverage of all key topics
- Compliance with style guidelines and structure
