# 阿里云新加坡 - 通用代理/VPN 配置方案

## 你的需求
- ✅ 服务器位置：新加坡（非香港）
- ✅ 稳定连接国际网络
- ✅ 可改 IP（独享 IP）
- ✅ 泛用：Claude Code、GitHub、其他国际服务

## 方案：云服务器自建代理（最稳定、合规）

### 为什么是自建而不是买商业 VPN？
| 对比 | 云服务器自建 | 商业 VPN |
|------|-------------|----------|
| 稳定性 | ⭐⭐⭐⭐⭐ 独享资源 | ⭐⭐⭐ 共享IP易被封 |
| 安全性 | ⭐⭐⭐⭐⭐ 完全控制 | ⭐⭐⭐ 不信任第三方 |
| 合规性 | ⭐⭐⭐⭐⭐ 企业云服务 | ⭐⭐ 灰色地带 |
| 成本 | ⭐⭐⭐⭐ 24-35元/月 | ⭐⭐⭐⭐ 20-50元/月 |
| 速度 | ⭐⭐⭐⭐⭐ 30Mbps带宽 | ⭐⭐⭐ 看运气 |

## 购买清单

### 步骤 1：注册阿里云国际
- 链接：https://www.alibabacloud.com
- 注册账号 + 实名认证（护照/驾照）

### 步骤 2：选购服务器
**产品**：轻量应用服务器 (Lightweight)
**区域**：新加坡 (Singapore Zone A)
**配置**：
- CPU：1核
- 内存：1GB 或 2GB
- 带宽：30Mbps（峰值）
- 流量：1TB/月
- 系统：Ubuntu 22.04 LTS

**价格**：约 $3.5-5/月（24-35元人民币）

**购买地址**：https://www.alibabacloud.com/product/swas

### 步骤 3：付款
- 支持支付宝、信用卡
- 首月约 30-50 元人民币
- 💬 **到这里联系我，我立即远程配置**

---

## 我会帮你配置的（5分钟搞定）

### 1. 安全组设置
开放端口：
- 22 (SSH管理)
- 8388 (Shadowsocks 代理)
- 443 (备用)

### 2. 安装代理服务
**方案 A：Shadowsocks（推荐，稳定快速）**
```bash
# 安装
apt update
apt install -y shadowsocks-libev

# 配置
服务器端口: 8388
密码: [你设置的强密码]
加密方式: aes-256-gcm
```

**方案 B：V2Ray（更隐蔽，抗干扰强）**
```bash
# 一键安装脚本
bash <(curl -L https://raw.githubusercontent.com/v2fly/fhs-install-v2ray/master/install-release.sh)

# 配置 VMess/VLESS 协议
```

**方案 C：Trojan（伪装成 HTTPS，最隐蔽）**
```bash
# 伪装成正常网站流量
# 需要域名（可选）
```

### 3. 客户端配置

#### macOS
- **ShadowsocksX-NG**（免费）
- **V2RayU**（免费）
- **ClashX**（推荐，功能强大）

#### Windows
- **Shadowsocks-Windows**
- **V2RayN**
- **Clash for Windows**

#### iOS
- **Shadowrocket**（付费，最好）
- **Quantumult X**

#### Android
- **Shadowsocks**
- **V2RayNG**

### 4. 测试连接
配置完成后，你可以：
- 浏览器访问 Google、GitHub、Claude.ai
- 终端通过代理运行 `claude`
- 手机全设备连接

---

## 使用场景

配置完成后，你可以：

1. **浏览器上网**
   - Chrome/Safari 配置代理插件
   - 访问任何国际网站

2. **终端命令行**
   ```bash
   # 设置代理环境变量
   export http_proxy=socks5://127.0.0.1:1080
   export https_proxy=socks5://127.0.0.1:1080
   
   # 运行任何命令
   curl https://api.github.com
   claude
   ```

3. **手机全设备**
   - iOS/Android 配置后，所有 App 走代理

4. **特定应用**
   - VS Code 代理设置
   - Git 代理设置
   - Docker 代理设置

---

## 费用总结

| 项目 | 费用 | 说明 |
|------|------|------|
| 阿里云新加坡服务器 | ~$4/月 | 约 28 元人民币 |
| 流量 | 包含 1TB/月 | 超出后约 $0.1/GB |
| 总计 | **约 30-35 元/月** | 比商业 VPN 更稳定 |

---

## 下一步

1. **去阿里云注册** → https://www.alibabacloud.com
2. **选购新加坡轻量服务器**
3. **付款后联系我**
4. **我 5 分钟内帮你配置好代理**
5. **你收到配置信息，全设备连接**

**准备好了吗？付完款马上喊我！** 🚀
