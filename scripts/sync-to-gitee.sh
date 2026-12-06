#!/usr/bin/env bash
# 把 GitHub 上的渡劫多端仓库同步为 Gitee 镜像。
# 用法：GITEE_TOKEN=xxx bash scripts/sync-to-gitee.sh
# 前置：在 Gitee 创建与个人 access token 对应的账号，token 需勾仓库读写权限。
set -euo pipefail

: "${GITEE_TOKEN:?请先设置 GITEE_TOKEN 环境变量}"

GITEE_USER="${GITEE_USER:-gjsvip}"
REPOS=(
  "dujie-app"
  "dujie-blog-android"
  "dujie-blog-ios"
  "dujie-blog-desktop"
  "dujie-blog-harmony"
)

for repo in "${REPOS[@]}"; do
  echo "→ 同步 $repo"
  # 用 Gitee 官方「从 GitHub 导入」接口（需要 token）
  curl -s -X POST "https://gitee.com/api/v5/repos" \
    -H "Content-Type: application/json" \
    -d "{\"access_token\":\"${GITEE_TOKEN}\",\"name\":\"${repo}\",\"import_repo_url\":\"https://github.com/gjsvip/${repo}.git\"}" \
    | python3 -c "import json,sys; d=json.load(sys.stdin); print('  ', d.get('full_name') or d.get('message'))" || true
done
