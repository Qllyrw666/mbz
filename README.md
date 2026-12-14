# 教育智能体平台

基于 FastAPI 的教育智能体平台，提供售前咨询、课程助教、自主练习、章节考试、智能批改和学情分析。前端采用静态 SPA，服务端按业务上下文组织。

## 本地启动

推荐 Python 3.10。复制 `.env.example` 为 `.env`，按需配置 DeepSeek 和课程接口。已购课程以配置的课程接口或本地购买同步记录为依据。

```powershell
python -m pip install -r requirements.txt
Copy-Item .env.example .env
python -m scripts.seed_demo
python -m uvicorn api.main:app --host 127.0.0.1 --port 8000
```

另开一个终端启动前端，然后打开 `http://127.0.0.1:5173`。FastAPI 接口文档位于 `http://127.0.0.1:8000/docs`。

```powershell
python -m http.server 5173 --bind 127.0.0.1 --directory frontend
```

## 运行资料

- 课件和常见问答位于 `data/`。助教向量库可用 `python -m contexts.teaching_assistant.infrastructure.ingest` 从课件构建。构建时请停止正在使用同一个 Milvus Lite 文件的服务。
- 已配置课程接口时，可用 `python -m scripts.sync_mbz_catalog` 同步目录。
- Docker、Nginx 和 Alembic 配置位于根目录及 `deploy/`。容器运行时应通过环境变量提供服务凭据。
- 接口和端口说明见 [API 契约](docs/api-contract.md)、[端口契约](docs/port-contract.md) 和 [错误码](docs/error-codes.md)。

教学助教的独立启动器和默认配置模板保留。首次使用 `--refresh-vectors` 可从课件重建向量库。该仓库未附预构建的向量数据库。
