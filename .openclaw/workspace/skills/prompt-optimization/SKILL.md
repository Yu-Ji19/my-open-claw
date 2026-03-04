---
name: prompt-optimization
description: Optimize prompts for better AI responses. Use when the user asks about prompt engineering, improving prompts, writing better instructions to AI, structuring prompts for clarity, or when responses need to be more accurate/structured/follow specific formats.
---

# Prompt Optimization

Guidelines for writing effective prompts to get better, more accurate, and structured AI responses.

## Core Principles

### CLEAR Framework
Structure prompts using:
- **C**ontext: Provide background and situation
- **L**imit: Define constraints and boundaries
- **E**xample: Show expected input/output patterns
- **A**ction: Specify exactly what to do
- **R**ole: Assign a persona or expertise level

### Progressive Specificity
Start broad, then narrow down based on response quality. Don't over-engineer initial prompts.

## Optimization Techniques

### 1. Structured Templates
Use delimiters and sections:
```
【角色】你是一位...
【背景】当前情况是...
【任务】请完成...
【约束】
- 必须...
- 不要...
【输出格式】用...格式返回
```

### 2. Few-Shot Examples
Provide 2-3 input/output examples when format matters:
```
示例1:
输入: ...
输出: ...

示例2:
输入: ...
输出: ...
```

### 3. Chain-of-Thought
Add reasoning steps for complex tasks:
- "让我们一步步思考"
- "先分析...再给出结论"
- "解释你的推理过程"

### 4. Output Constraints
Be explicit about format:
- "用JSON格式"
- "返回前3个结果"
- "控制在200字以内"
- "用表格对比"

### 5. Self-Check Instructions
Add validation steps:
- "完成后检查是否符合..."
- "如果不确定，说不知道"
- "确认...后再输出"

## Common Patterns by Task Type

### For Code Tasks
```
【语言/框架】Python/FastAPI
【功能】实现用户认证
【约束】
- 使用JWT
- 包含密码哈希
- 处理错误情况
【示例输入】username=test, password=123456
【期望输出】token或错误信息
```

### For Analysis Tasks
```
【数据】...
【分析目标】...
【维度】...
【输出格式】结论+数据支撑
```

### For Creative Tasks
```
【风格】...
【受众】...
【长度】...
【必须包含】...
【避免】...
```

### For Tool Use
```
使用XX工具完成...
参数:
- file: xxx
- format: json
- limit: 10
```

## Anti-Patterns to Avoid

1. **Vague requests**: "帮我弄一下这个" → 没有可操作信息
2. **Over-constraining**: 太多限制导致无法有效回答
3. **No context**: 假设AI知道之前的所有对话
4. **Ambiguous format**: 没说清要什么格式输出
5. **Conflicting instructions**: "要详细但要简短"

## Quick Fixes

| Problem | Solution |
|---------|----------|
| Response too vague | Add "具体说明..." or "举例说明" |
| Wrong format | Explicit: "用...格式" + example |
| Hallucination | "基于提供的信息..." + "不确定就说不知道" |
| Too long | "控制在X字" or "分点列出前N项" |
| Off-topic | Refine context/constraints |

## When to Apply

Apply these techniques when:
- User asks about writing better prompts
- Responses are consistently off-target
- Need structured/structured output
- Complex multi-step tasks
- Specific format requirements exist
- Tool calling needs precision
