# AdsPilot

一个会投放的 AI，不是一个让你登录的系统。

## AdsPilot 是什么

AdsPilot 是 AI 原生的 Google Ads 自动投放工具。没有 Web 后台，没有登录系统，没有订阅计费。用户对 AI 说话，AI 操作 Google Ads API。

OAuth token 存在用户本机，平台零留存。代码开源，分发走 OpenClaw skill，部署在用户自己的机器上。

## 四块核心能力

**① 联盟 API 对接**
可插拔 AffiliateProvider 接口。AI 从联盟第一方结构化数据里选 offer、设计广告文案。新增联盟只需实现 interface，不改主干。

**② Google Ads 关键词数据**
KeywordProvider 接口抽象关键词数据来源。Google Ads API 是首发实现，API 未批时 CSV 导入自动兜底，系统不瘫。

**③ 真实流量源 + 反作弊过滤**
买来的真实流量经埋点入库，四层反作弊过滤假流量：

| 层 | 机制 | 延迟 |
|---|---|---|
| 第一层 | 入口指纹（IP 情报 + UA 异常 + 头一致性） | 毫秒级，同步 |
| 第二层 | 频率窗口（同 IP/指纹 在时间窗口内的点击频次） | 毫秒级，Redis 计数 |
| 第三层 | 行为信号（停留时间、交互、JS 执行） | 秒级，异步回填 |
| 第四层 | 转化回溯（联盟回传拒付 → 反标对应点击） | 天级，离线批处理 |

IP 情报可插拔（IPIntelProvider 接口，首发 IPQS）。实时规则引擎 + 离线 ML 模型双引擎并行。冷启动规则扛，样本够了 AI 接管。

**④ MCC 多账户管理 + 指纹浏览器 API**
Google Ads API 管理多账户数据。BrowserProvider 接口对接指纹浏览器（首发 AdsPower），多账户会话隔离。

## 为什么没有登录系统

传统 SaaS 需要登录系统、订阅计费、多租户权限、token 托管，因为它的架构是"平台替你干活"。

AdsPilot 的架构是"AI 替你干活"。用户本机装好，浏览器完成 Google 授权，token 归用户自己。AI 直接操作 API，不需要中间有一个 Web 后台。

登录系统、订阅计费、多租户权限、token 托管，在这个范式下从设计上就不该存在。

## 可插拔架构

所有第三方集成统一走 provider interface：

| Provider | 接口 | 首发实现 |
|---|---|---|
| 联盟 | AffiliateProvider | CJ / Impact |
| 关键词 | KeywordProvider | Google Ads API |
| 流量源 | TrafficProvider | Native |
| IP 情报 | IPIntelProvider | IPQS |
| AI | AIProvider | Claude / DeepSeek |
| 指纹浏览器 | BrowserProvider | AdsPower |

新增同类只实现 interface，不改主干。

## 当前服务

| Service | 职责 |
|---|---|
| adscenter | Google Ads API（关键词、MCC、投放执行） |
| aicore | AI 抽象层（选 offer / 设计广告 / 反作弊推理） |
| affiliate | 联盟 API 对接（待建） |
| traffic | 真实流量源接入 + 埋点（待建） |
| antifraud | 反作弊过滤（待建） |
| browserpool | 指纹浏览器 API（待建） |
| siterank | 站点 / 关键词排名信号 |
| recommendations | 优化建议 |
| bff | Backend-for-frontend 聚合 |
| console | 管理后端 |
| gateway-middleware | 路由中间件 |
| projector | 事件投影 / 读模型 |
| useractivity | 活动追踪 |
| proxy-pool | IP 代理池 |

## 技术栈

- 后端：Go 1.25.1+，微服务，go.work 工作区
- 前端：Next.js + TypeScript（pnpm / turbo）
- 数据：PostgreSQL + Redis
- 部署：Docker Compose，用户自己的 VPS，禁用 Serverless
- AI：可插拔 AIProvider，选 offer 走 Claude，反作弊推理走便宜模型

## 快速开始

```bash
cp .env.example .env
# 编辑 .env，填入你自己的凭证

# 后端
go work sync && go build ./...

# 前端
pnpm install && pnpm build
```

## 配置

| 变量 | 说明 |
|---|---|
| `DATABASE_URL` | PostgreSQL 连接串 |
| `REDIS_URL` | Redis 连接串 |
| `CREDENTIAL_ENC_KEY` | 32 字节，凭证加密密钥 |
| `GOOGLE_ADS_DEVELOPER_TOKEN` | 你自己的 Developer Token |
| `GOOGLE_ADS_OAUTH_CLIENT_ID` | 你自己的 OAuth Client ID |
| `GOOGLE_ADS_OAUTH_CLIENT_SECRET` | 你自己的 OAuth Client Secret |

凭证全走环境变量 + AES 加密入库。代码仓库零明文密钥。

## 铁律

- 反作弊 = 过滤假流量，不是制造假流量
- OAuth token 存用户本机，平台零留存
- 凭证不进代码
- 所有第三方集成走 provider interface
- VPS 部署，禁用 Serverless

## License

MIT
