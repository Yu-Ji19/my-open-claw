# 阿里云新加坡服务器 + Claude Code 配置方案

## 步骤清单

### 步骤 1: 注册阿里云国际版账户
- 访问: https://www.alibabacloud.com
- 用邮箱注册（建议用企业邮箱）
- 完成实名认证（需要护照或驾照）
- ⚠️ 付款时联系我

### 步骤 2: 选购服务器
**推荐配置:**
- 区域: 新加坡 (Singapore)
- 实例: 轻量应用服务器 (Lightweight)
- 配置: 1核1G 或 1核2G
- 系统: Ubuntu 22.04 LTS
- 带宽: 30Mbps（峰值）
- 价格: 约 $3.5-5/月（24-35元人民币）

**购买链接:**
https://www.alibabacloud.com/product/swas

### 步骤 3: 配置安全组
开放端口:
- 22 (SSH)
- 80 (HTTP) - 可选
- 443 (HTTPS) - 可选
- 自定义代理端口（如 8388）

### 步骤 4: 连接到服务器
```bash
ssh root@<你的服务器IP>
```

### 步骤 5: 安装 Claude Code
```bash
# 更新系统
apt update && apt upgrade -y

# 安装 Node.js 18+
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt-get install -y nodejs

# 安装 Claude Code
npm install -g @anthropic-ai/claude-code

# 验证安装
claude --version
```

### 步骤 6: 配置代理服务（可选）
如果需要本地电脑也能通过这台服务器访问国际网络:

```bash
# 安装 shadowsocks-libev
apt install -y shadowsocks-libev

# 配置
mkdir -p /etc/shadowsocks-libev
cat > /etc/shadowsocks-libev/config.json <<EOF
{
    "server":"0.0.0.0",
    "server_port":8388,
    "password":"<设置一个强密码>",
    "timeout":300,
    "method":"aes-256-gcm"
}
EOF

# 启动
systemctl enable shadowsocks-libev
systemctl start shadowsocks-libev
```

### 步骤 7: 测试 Claude Code
```bash
claude -p "Hello from Alibaba Cloud Singapore!"
```

## 本地电脑配置

### macOS/Linux 快捷连接
```bash
# 添加到 ~/.ssh/config
Host claude-sg
    HostName <服务器IP>
    User root
    Port 22
    IdentityFile ~/.ssh/aliyun_sg

# 连接
ssh claude-sg
claude
```

### 使用 VS Code Remote
1. 安装 Remote-SSH 插件
2. 连接到你的服务器
3. 在服务器上直接运行 claude

## 费用预算

| 项目 | 费用 | 周期 |
|------|------|------|
| 阿里云新加坡轻量 | ~$3.5-5/月 | 按月 |
| Claude Code API | 按使用量 | 按token |
| 流量 | 通常1TB/月够用 | 包含 |

**首月总预算: 约 30-50 元人民币**

## 下一步

完成步骤 1-2（注册+选购）后，
联系我确认付款，
然后我远程配置步骤 3-7。
