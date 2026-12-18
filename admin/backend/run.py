"""开发启动脚本：python run.py

请先激活已安装主项目依赖的 Python 环境。
"""

from __future__ import annotations

import sys

# 只读引用原项目模型，避免在其目录下生成新的 __pycache__
sys.dont_write_bytecode = True

import uvicorn  # noqa: E402
from app.config import get_settings  # noqa: E402

if __name__ == "__main__":
    settings = get_settings()
    uvicorn.run(
        "app.main:app",
        host=settings.host,
        port=settings.port,
        reload=False,
        log_level="info",
    )
