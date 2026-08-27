# ---- 基礎映像 ----
FROM python:3.13-slim
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# 安裝系統套件：ffmpeg、curl、make
RUN apt-get update && \
    apt-get install -y ffmpeg curl make && \
    rm -rf /var/lib/apt/lists/*

# 工作目錄
WORKDIR /app

# 複製專案依賴定義與鎖定檔
COPY pyproject.toml uv.lock* README.md Makefile ./

# 安裝依賴
RUN uv sync --frozen --no-cache || uv sync --no-cache

# 複製 Web app 原始碼
COPY app.py ./
COPY templates/ ./templates/

# 暴露 Flask 預設 port
EXPOSE 5001

# 預設啟動：使用 uv run 來啟動 Flask
ENTRYPOINT ["uv", "run", "python", "app.py"]

