# Feishu Bot Setup — Full Automation

## Purpose

Automate the complete Feishu Open Platform app creation and configuration, so OpenClaw can chat with users through Feishu. The user only needs to scan a QR code to log in.

## Prerequisites

- OpenClaw gateway is installed and running
- Browser tool is available (with Playwright installed for screenshots)
- User has a Feishu account with enterprise admin access (or can get approval)

## Procedure

### Step 1: Open Feishu Developer Console & Handle Login

1. Open browser: `browser open https://open.feishu.cn/app`
2. Wait for the page to load: `browser wait --load networkidle`
3. Take a snapshot to understand the page: `browser snapshot`
4. If on a login page (look for QR code or login form):
   a. Locate the QR code element via snapshot ref
   b. Screenshot the QR code: `browser screenshot` (or `--ref <qr-ref>` if identifiable)
   c. Send to user with message: "请用飞书扫码登录开放平台" + `MEDIA:<screenshot-path>`
   d. Wait for login to complete: `browser wait --url "**/app**" --timeout-ms 120000`
   e. If timeout, screenshot current state and ask user to try again
5. Confirm login success with a snapshot

### Step 2: Create Enterprise App

1. On the app list page, look for "创建企业自建应用" or "Create Custom App" button
2. Take snapshot, find the button ref, click it: `browser click <ref>`
3. Fill in the app creation form:
   - App name: "OpenClaw Assistant" (or ask user for preferred name)
   - Description: "OpenClaw AI 助手飞书机器人"
4. Submit the form
5. Wait for redirect to the new app's detail page
6. Confirm app created successfully

### Step 3: Copy Credentials

1. Navigate to "Credentials & Basic Info" (凭证与基础信息) if not already there
2. Take snapshot to find App ID and App Secret
3. Extract the App ID (`cli_xxx` format) from the page text
4. Click to reveal/copy App Secret
5. Store both values — they'll be needed for Step 7

### Step 4: Configure Permissions

1. Navigate to "Permissions" (权限管理) page
2. Look for "Batch import" or "批量开通" button
3. Click it and paste the permissions JSON:

```json
{
  "scopes": {
    "tenant": [
      "application:application:self_manage",
      "contact:user.employee_id:readonly",
      "event:ip_list",
      "im:chat",
      "im:chat.access_event.bot_p2p_chat:read",
      "im:chat.members:bot_access",
      "im:message",
      "im:message.group_at_msg:readonly",
      "im:message.group_msg",
      "im:message.p2p_msg:readonly",
      "im:message:readonly",
      "im:message:send_as_bot",
      "im:resource",
      "docs:document.content:read",
      "sheets:spreadsheet",
      "wiki:wiki:readonly"
    ],
    "user": [
      "im:chat.access_event.bot_p2p_chat:read"
    ]
  }
}
```

4. Confirm and submit

### Step 5: Enable Bot Capability

1. Navigate to "App Capabilities" (应用能力) or "Add Capability" (添加应用能力)
2. Find the "Bot" (机器人) option
3. Enable it / toggle it on
4. Set bot display name if prompted

### Step 6: Configure Event Subscription

**Note:** This step requires the OpenClaw gateway to be running with the Feishu plugin installed.

1. Navigate to "Event Subscription" (事件订阅)
2. Select "Use long connection to receive events" (使用长连接接收事件) — WebSocket mode
3. Add event: `im.message.receive_v1` (接收消息)
4. Save
5. If save fails (gateway not running), note this and come back after Step 7

### Step 7: Publish the App

1. Navigate to "Version Management & Release" (版本管理与发布)
2. Click "Create Version" (创建版本)
3. Fill in version number (e.g. "1.0.0") and update description
4. Set availability scope (suggest: all employees, or let user choose)
5. Submit for release
6. Note: may need admin approval for enterprise apps

### Step 8: Configure OpenClaw Locally

1. Check if Feishu plugin is installed: look for `@openclaw/feishu` in openclaw.json
2. If not installed, run: `openclaw plugins install @openclaw/feishu`
3. Configure the channel in `~/.openclaw/openclaw.json`:

```json
{
  "channels": {
    "feishu": {
      "enabled": true,
      "appId": "<APP_ID from Step 3>",
      "appSecret": "<APP_SECRET from Step 3>",
      "domain": "feishu",
      "dmPolicy": "open",
      "allowFrom": ["*"]
    }
  }
}
```

4. Add binding to route messages to main agent:

```json
{
  "bindings": [
    {
      "agentId": "main",
      "match": { "channel": "feishu", "accountId": "default" }
    }
  ]
}
```

5. Restart gateway: `openclaw gateway restart`

### Step 9: Verify

1. If Step 6 was skipped, go back and complete event subscription now (gateway is running)
2. Ask user to open Feishu, find the bot, and send a test message
3. Check `openclaw logs --follow` for incoming messages
4. Confirm round-trip: user sends message → bot replies

## Fallback Strategy

- **QR code scan timeout:** Re-screenshot and re-send. Ask if user has the right Feishu app.
- **Page layout changed:** Use snapshot to re-orient. Don't rely on hardcoded selectors — use text matching and snapshot refs.
- **Permission batch import unavailable:** Fall back to adding permissions one by one via the UI.
- **Event subscription fails:** Skip it, configure OpenClaw first (Step 8), then come back.
- **App approval pending:** Inform the user that admin approval is needed and the bot will work once approved.

## Safety

- App Secret is sensitive. Don't write it to memory files or daily logs.
- Don't overwrite existing Feishu channel config without asking.
- If the user already has a Feishu channel configured, confirm before modifying.
