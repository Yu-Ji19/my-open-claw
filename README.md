# My OpenClaw Backup

这是我的 OpenClaw 配置文件备份仓库。

## 包含内容

- `openclaw.json` - OpenClaw 主配置文件
- `workspace/` - 工作目录（包含 SOUL.md, AGENTS.md, 技能等）
- `extensions/` - 扩展插件（如有）

## 使用方法

### 1. 全新安装恢复

```bash
# 克隆仓库
git clone https://github.com/Yu-Ji19/my-open-claw.git
cd my-open-claw

# 运行恢复脚本
chmod +x restore.sh
./restore.sh
```

### 2. 手动恢复

```bash
# 备份现有配置（可选）
cp -r ~/.openclaw ~/.openclaw.backup.$(date +%Y%m%d)

# 复制文件
mkdir -p ~/.openclaw
cp openclaw.json ~/.openclaw/
cp -r workspace/* ~/.openclaw/workspace/ 2>/dev/null || true
cp -r extensions/* ~/.openclaw/extensions/ 2>/dev/null || true

# 重启 Gateway
openclaw gateway restart
```

### 3. 更新备份

```bash
cd ~/my-open-claw
./update-backup.sh  # 如果有创建的话
# 或者手动复制后 git push
```

## 文件说明

| 文件/目录 | 说明 |
|----------|------|
| `openclaw.json` | OpenClaw 核心配置，包含 agents、gateway 设置等 |
| `workspace/` | 工作目录，包含 SOUL.md、AGENTS.md、技能、记忆等 |
| `extensions/` | 扩展插件目录 |
| `restore.sh` | 自动恢复脚本 |

## 注意事项

1. **路径修复**: restore.sh 会自动修复配置文件中的用户路径
2. **权限**: 确保脚本有执行权限 (`chmod +x restore.sh`)
3. **备份**: 恢复前会自动备份现有配置
4. **Gateway**: 恢复后会自动重启 gateway

## 相关链接

- [OpenClaw GitHub](https://github.com/jaredhanson/openclaw)
- [OpenClaw 文档](https://openclaw.dev/)

---
*备份时间: $(date)*
