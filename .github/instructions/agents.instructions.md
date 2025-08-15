# AI Agents Article Authoring Instructions

## Purpose
Provide detailed guidelines for writing articles about AI Agents, including definitions, architectures, use cases, agent types, and implementation patterns.

## Article Structure
1. **Title**: Engaging and descriptive.
2. **Excerpt**: Brief summary (2-3 sentences).
3. **Introduction**: Problem statement and importance of AI agents.
4. **Agent Fundamentals**: Definitions, agent vs. model distinctions.
5. **Agent Architectures**:
   - Single-agent vs. multi-agent systems
   - Reactive vs. deliberative agents
   - Planner-based, behavior tree, and rule-based architectures
6. **Core Components**:
   - Perception modules (e.g., LMs, retrieval)
   - Reasoning modules (e.g., planning algorithms)
   - Execution modules (e.g., tool use, API calls)
7. **Implementation Patterns**:
   - Tool-enabled LLM agents (e.g., LangChain)
   - Agent orchestration frameworks (e.g., Microsoft Semantic Kernel, AutoGen)
8. **Use Cases & Case Studies**:
   - Chatbots, autonomous decision making, task automation
9. **Best Practices & Safety**:
   - Prompt design for agents
   - Handling failures and retries
   - Safety and ethical considerations
10. **Practical Examples**:
    - Code samples using popular libraries (LangChain, Semantic Kernel)
    - Sample architectures with diagrams
11. **Performance & Scalability**:
    - Latency considerations
    - Cost optimization
12. **Conclusion & Next Steps**
13. **References & Further Reading**

## Style Guidelines
- Write in clear, concise language.
- Use active voice.
- Define technical terms on first use.
- Use headings (`##`, `###`) and bullet lists.
- Include diagrams (Mermaid or exported images).
- Format code in fenced blocks with language annotations.

## Key Points to Cover
- Agent definition and taxonomy
- Architectural patterns (reactive, deliberative, hybrid)
- Tool integrations and frameworks
- Coordination in multi-agent systems
- Reliability and monitoring
- Ethical and safety guidelines

## Common Pitfalls
- Overcomplicating agent pipelines
- Ignoring failure handling and retries
- Lack of monitoring and observability
- Ethical risks and misuse scenarios

## Validation & Review Checklist
Use the Technical Review Checklist from `.github/prompts/review-checklist.prompt.md` to verify:
- Accuracy of agent fundamentals and architectures
- Clarity and correctness of diagrams
- Validity and efficiency of code examples
- Coverage of safety and ethical considerations
- Alignment with style and structure guidelines
