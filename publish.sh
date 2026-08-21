#!/usr/bin/env bash
# ============================================================================
# publish.sh — 发布 cockpit-ui-skill 到 GitHub(degit 模板源)
# ============================================================================
set -euo pipefail

REPO="git@github.com:KrasAndy/cockpit-ui-skill.git"

echo "🚀 Publishing cockpit-ui-skill (Claude skill template)"
echo ""

cat > .gitignore << 'EOF'
.DS_Store
*.log
node_modules/
EOF

git add -A
git commit -m "chore(release): v0.1.0 — 初始发布 cockpit-ui skill 模板(SKILL.md + cheatsheet + demo links)"

if git remote get-url origin >/dev/null 2>&1; then
  git push -u origin main
  git tag "v0.1.0"
  git push --tags
else
  echo "  ⚠ 未配置 origin remote,请先:"
  echo "    gh repo create KrasAndy/cockpit-ui-skill --public --source=. --push"
fi

echo ""
echo "✅ Done! cockpit-ui-skill 已发布"
echo "   使用: gh repo clone KrasAndy/cockpit-ui-skill ~/.claude/skills/cockpit-ui"
