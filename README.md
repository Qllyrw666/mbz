# 码帮智教育智能体平台

项目包含课程咨询、课程答疑、自主练习、章节考试、自动批改和学情看板。此仓库发布可运行的项目快照，源码基线为团队 first-merge 的 f062f78。

## 本地运行

需要 Python 3.10 或兼容版本。先安装依赖，再从 .env.example 创建本地 .env 并填写所需环境变量和服务凭据。请将凭据留在本机。

```bash
python -m pip install -r requirements.txt
python -m alembic upgrade head
python -m uvicorn api.main:app --host 127.0.0.1 --port 8000
```

在另一个终端启动前端。

```bash
python -m scripts.preview_frontend --frontend-only
```

页面地址为 http://127.0.0.1:5173，后端健康检查为 http://127.0.0.1:8000/health。真实登录与已购课程功能依赖已授权的码帮主账号和课程同步配置。课程目录与已购记录分别由 scripts.sync_mbz_catalog 和 scripts.sync_purchased_courses 管理，调用前可用 --help 确认参数。

## 检索资料与部署

data/docs 和 data/faq.md 是答疑与咨询所用的知识资料。助教独立启动方式和向量快照见[助教部署指引](contexts/teaching_assistant/interface/web/README.md)。需要从课件重建向量库时，先停止占用同一向量库的应用，再执行 python -m contexts.teaching_assistant.infrastructure.ingest。

Docker 部署使用仓库内的 Dockerfile、docker-compose.yml 和 deploy/，可先用 docker build -f deploy/base.Dockerfile -t ai-assistant-base:local . 构建依赖镜像，再执行 docker compose up --build。生产配置、模型和数据卷按环境配置。

接口与模块对接见[API 契约](docs/api-contract.md)、[错误码](docs/error-codes.md)和[集成说明](docs/integration.md)。
