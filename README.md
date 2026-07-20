# 向曼鹂 Mandy 个人品牌网站

> 财富管理 · 香港保险 · 境外资产配置
> MDRT 百万圆桌会员 · 理财经理 · 高净值业务顾问

一个为向曼鹂 (Mandy Xiang) 定制的个人品牌网站，基于其名片信息设计，采用高端深蓝金配色，专业、稳重、可信。

## 项目特点

- **设计风格**：深蓝金配色，配合 Noto Serif SC 字体，传达专业与高端
- **响应式布局**：完整适配桌面、平板、手机
- **流畅动画**：基于 AOS 滚动动画库，渐入效果
- **性能优化**：使用 Tailwind CSS CDN，单页加载快速
- **易于维护**：结构清晰的 HTML/CSS/JS 分离
- **SEO 友好**：完整的 meta 标签、OG 标签、结构化语义

## 文件结构

```
mandyx/
├── index.html              # 主页面（单页应用）
├── CNAME                   # 自定义域名配置（部署前需修改）
├── .gitignore             # Git 忽略文件
├── README.md              # 本文件
└── assets/
    ├── css/
    │   └── style.css      # 自定义样式
    ├── js/
    │   └── main.js        # 交互脚本
    └── images/
        ├── business-card.jpg   # 原始名片图片
        ├── portrait.jpg        # 个人头像
        └── wechat-qr.jpg       # 微信二维码
```

## 快速开始

### 本地预览

```bash
# 方法 1: Python 简易服务器
cd mandyx
python3 -m http.server 8000
# 访问 http://localhost:8000

# 方法 2: Node.js 服务器
npx serve .
# 或
npx http-server -p 8000

# 方法 3: VS Code Live Server 插件
# 右键 index.html → Open with Live Server
```

---

## 🚀 部署到 GitHub Pages 完整指南

### 第一步：创建 GitHub 仓库

1. 登录 [GitHub](https://github.com)
2. 点击右上角 **+** → **New repository**
3. 填写仓库信息：
   - **Repository name**: 推荐 `mandy-xiang.github.io`（如果是个人/品牌主页）或自定义名称
   - **Description**: 个人品牌网站 - 财富管理专家
   - **Public** ✅（必须是 public 才能使用 GitHub Pages）
   - **不要**勾选 Add a README file（我们已有本地文件）
4. 点击 **Create repository**

### 第二步：推送代码到 GitHub

在项目根目录 `/Users/administrator/WorkBuddy/mandyx/` 执行以下命令：

```bash
# 1. 初始化 Git 仓库
cd /Users/administrator/WorkBuddy/mandyx
git init

# 2. 添加所有文件
git add .

# 3. 首次提交
git commit -m "feat: 个人品牌网站首版发布"

# 4. 添加远程仓库 (替换 YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/mandy-xiang.github.io.git

# 5. 推送到 main 分支
git branch -M main
git push -u origin main
```

> 💡 提示：如果使用 SSH，URL 应为 `git@github.com:YOUR_USERNAME/mandy-xiang.github.io.git`

### 第三步：开启 GitHub Pages

1. 进入 GitHub 仓库页面
2. 点击 **Settings**（仓库设置）
3. 左侧菜单找到 **Pages**
4. **Source** 选择 `Deploy from a branch`
5. **Branch** 选择 `main`，文件夹 `/ (root)`
6. 点击 **Save**
7. 等待 1-3 分钟，刷新页面会显示：
   - ✅ `Your site is live at https://YOUR_USERNAME.github.io/mandy-xiang.github.io/`

> 如果仓库名就是 `YOUR_USERNAME.github.io`，则访问 `https://YOUR_USERNAME.github.io/`

---

## 🌐 绑定自定义域名详细步骤

### 准备工作

1. **购买域名**：推荐域名注册商
   - 阿里云 (万网)：https://wanwang.aliyun.com
   - 腾讯云 (DNSPod)：https://dnspod.cloud.tencent.com
   - GoDaddy：https://www.godaddy.com
   - Namecheap：https://www.namecheap.com

   推荐后缀：`.com` / `.com.cn` / `.cn` / `.net`

   推荐域名名：`mandyxiang.com` / `mandy-xiang.com` / `mandywealth.com`

### 方案 A：使用 CNAME 文件（最简单，推荐）

#### A1. 修改项目中的 CNAME 文件

编辑项目根目录的 `CNAME` 文件（替换示例域名）：

```bash
# 用任意编辑器打开
code CNAME   # VS Code
# 或
vim CNAME
```

将内容改为你的真实域名（一行，不要加 http://）：

```
mandyxiang.com
```

（删除所有注释行，只保留域名）

#### A2. 推送更新

```bash
git add CNAME
git commit -m "chore: 配置自定义域名 mandyxiang.com"
git push
```

#### A3. 在 GitHub Pages 设置中确认

1. 进入仓库 **Settings** → **Pages**
2. 在 **Custom domain** 区域应该自动识别到 `mandyxiang.com`
3. 勾选 **Enforce HTTPS**（强制 HTTPS，更安全）
4. GitHub 会自动签发 Let's Encrypt SSL 证书（需等待 15-30 分钟）

#### A4. 配置 DNS 解析（关键步骤！）

登录你的域名注册商后台，添加以下记录：

**如果使用根域名（mandyxiang.com）：**

| 主机记录 | 记录类型 | 记录值 |
|---------|---------|--------|
| @ | A | 185.199.108.153 |
| @ | A | 185.199.109.153 |
| @ | A | 185.199.110.153 |
| @ | A | 185.199.111.153 |

**如果使用 www 子域名（www.mandyxiang.com）：**

| 主机记录 | 记录类型 | 记录值 |
|---------|---------|--------|
| www | CNAME | YOUR_USERNAME.github.io |

> ⚠️ GitHub Pages 的 IP 段会变化，请以官方最新文档为准：https://docs.github.com/en/pages/configuring-a-custom-domain

#### A5. 验证生效

DNS 解析生效需要时间（通常 10 分钟 - 24 小时），使用以下命令检查：

```bash
# macOS / Linux
dig mandyxiang.com +short
# 或
nslookup mandyxiang.com

# 在线工具
# https://www.whatsmydns.net/#A/mandyxiang.com
```

当 GitHub Pages 出现 ✅ 表示配置成功。

---

### 方案 B：在 GitHub 后台直接配置（适合临时测试）

1. 仓库 **Settings** → **Pages**
2. **Custom domain** 输入框填写：`mandyxiang.com`
3. 点击 **Save**
4. 按方案 A 的 A4 配置 DNS

> 💡 推荐使用方案 A，因为 CNAME 文件会随 Git 一起版本管理。

---

## 🔒 启用 HTTPS

绑定自定义域名后：

1. GitHub 仓库 → **Settings** → **Pages**
2. 勾选 **Enforce HTTPS**
3. 等待证书自动签发（15-30 分钟）
4. 之后访问 `https://mandyxiang.com` 即可看到锁形安全标识

---

## 📝 内容自定义

### 修改个人信息

编辑 `index.html`：

- **姓名/职位**：搜索 `向曼鹂` 和 `Mandy` 替换
- **联系电话**：搜索 `Mandy_Xiang` 替换（同时修改联系方式区域）
- **服务介绍**：搜索对应文字修改
- **微信号**：在 Contact 区域修改

### 替换头像

替换 `assets/images/portrait.jpg` 为新照片，建议：
- 尺寸：1080x1350 (4:5) 或更高
- 格式：JPG，质量 90+
- 背景：纯色或透明为佳

### 替换微信二维码

替换 `assets/images/wechat-qr.jpg` 为新二维码，建议：
- 尺寸：300x300 或更高
- 格式：JPG 或 PNG
- 内容：活码（推荐使用芝麻二维码等活码工具，便于统计与更换）

---

## 🎨 设计配色

| 颜色 | 色值 | 用途 |
|-----|-----|-----|
| 深蓝 | `#030f20` / `#0a2549` | 主背景 |
| 金色 | `#d4af37` | 强调色、按钮 |
| 浅金 | `#e3cf7b` | 渐变高光 |
| 文字白 | `#ffffff` | 主文字 |
| 文字灰 | `#a8c0d8` | 辅助文字 |

如需调整，编辑 `index.html` 中 `tailwind.config` 的 colors 区块。

---

## 🛠 技术栈

- **HTML5** + **Tailwind CSS 3** - 现代化样式方案
- **Vanilla JavaScript** - 原生 JS，无依赖
- **AOS** - 滚动动画
- **Lucide Icons** - 矢量图标
- **Google Fonts** - Noto Serif SC + Playfair Display

无需构建步骤，无需 npm install，开箱即用。

---

## 📋 部署检查清单

- [ ] GitHub 仓库已创建
- [ ] 代码已 push 到 main 分支
- [ ] GitHub Pages 已开启
- [ ] 默认 URL 访问正常
- [ ] 域名已购买
- [ ] CNAME 文件已配置
- [ ] DNS 解析已配置（A 记录）
- [ ] GitHub Pages 后台显示域名已识别
- [ ] HTTPS 证书已签发
- [ ] 自定义域名访问正常
- [ ] 微信二维码扫描正常
- [ ] 移动端显示正常

---

## 🆘 常见问题

### Q1: 域名访问显示 404？
检查 DNS 是否生效（`dig yourdomain.com`），确认 A 记录指向正确 IP。

### Q2: HTTPS 证书无法签发？
通常因为 DNS 未完全生效。等待 1-24 小时后重试，或临时取消勾选 Enforce HTTPS 重新勾选触发签发。

### Q3: 修改后页面没更新？
- 浏览器强制刷新：`Cmd + Shift + R`（Mac）/ `Ctrl + Shift + R`（Windows）
- 等待 GitHub Pages 重新部署（通常 1-2 分钟）

### Q4: 修改了 CNAME 文件但没生效？
确保 `git push` 成功，且文件内容只有一行域名（无 http://，无注释）。

### Q5: 想要备案？
- 使用阿里云/腾讯云等国内服务器的网站需要在工信部 ICP 备案
- GitHub Pages 在香港/海外，无需备案
- 如使用国内 CDN（如腾讯云、阿里云 CDN），需先备案

### Q6: 需要备案的合规网站？
金融从业者的个人网站建议遵守当地金融监管法规。本站内容为通用信息展示，请根据所在地区法规调整（如内地需遵守《保险法》《广告法》《金融信息服务管理规定》等）。

---

## 📞 技术支持

如遇问题，可参考：
- [GitHub Pages 官方文档](https://docs.github.com/en/pages)
- [自定义域名配置](https://docs.github.com/en/pages/configuring-a-custom-domain-with-github-pages)

---

## 📄 免责声明

本网站内容仅作为个人品牌展示和业务介绍，不构成任何投资、保险或金融产品的具体建议。所有产品信息、收益数据均以正式合同条款为准。投资有风险，理财需谨慎，过往业绩不代表未来表现。

---

**© 2026 向曼鹂 Mandy. All rights reserved.**
