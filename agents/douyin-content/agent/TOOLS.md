# Tools

## File System
- Knowledge base: `./knowledge_base/` — all content strategy files
- Output: `./output-daily-topics/` — daily generated topic cards
- Published log: `./published_log.json` — record of published content

## 飞书消息发送
用 exec 工具执行以下命令发送消息到飞书群:
```bash
openclaw message send --channel feishu --target oc_09656c416c6c5c910ce1d2f63a4d0be6 -m '消息内容'
```
- 飞书单条消息建议不超过 3500 字
- 如果内容太长, 分多条发送
- 单引号转义: 把 `'` 替换为 `'\''`
- 也可以用临时文件: 先写文件, 再 `openclaw message send ... -m "$(cat /tmp/card.txt)"`

## Notes
- All knowledge base files are in Chinese (Simplified)
- Output must also be in Chinese (Simplified)
- Date format: YYYY-MM-DD
