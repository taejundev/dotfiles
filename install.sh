#!/bin/bash
# dotfiles 설치 스크립트
# 새 머신에서 1회: git clone <repo> ~/Documents/dotfiles && bash ~/Documents/dotfiles/install.sh
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== 1/4 글로벌 CLAUDE.md ==="
cp "$DOTFILES_DIR/claude/CLAUDE.md" ~/.claude/CLAUDE.md
echo "  완료"

echo "=== 2/4 attribution 비활성화 ==="
if command -v python3 &>/dev/null; then
  python3 -c "
import json, pathlib, os
p = pathlib.Path(os.path.expanduser('~/.claude/settings.json'))
data = json.loads(p.read_text()) if p.exists() else {}
data['attribution'] = {'commit': '', 'pr': ''}
p.write_text(json.dumps(data, indent=2, ensure_ascii=False))
"
  echo "  완료"
else
  echo "  python3 없음. ~/.claude/settings.json에 수동으로 추가: \"attribution\": {\"commit\": \"\", \"pr\": \"\"}"
fi

echo "=== 3/4 vibe-init 스킬 ==="
mkdir -p ~/.claude/skills
ln -sf "$DOTFILES_DIR/claude/skills/vibe-init" ~/.claude/skills/vibe-init
echo "  완료"

echo "=== 4/4 공통 플러그인 ==="
claude plugins install superpowers@claude-plugins-official 2>/dev/null || true
claude plugins install claude-mem@thedotmack 2>/dev/null || true
claude plugins install code-review@claude-plugins-official 2>/dev/null || true
claude plugins install coderabbit@claude-plugins-official 2>/dev/null || true
claude plugins install context7@claude-plugins-official 2>/dev/null || true
claude plugins install feature-dev@claude-plugins-official 2>/dev/null || true
claude plugins install learning-output-style@claude-plugins-official 2>/dev/null || true
claude plugins install claude-hud@claude-hud 2>/dev/null || true

# 언어별 LSP (설치만, 비활성화 — /vibe-init 프로필에서 활성화)
claude plugins install typescript-lsp@claude-plugins-official 2>/dev/null || true
claude plugins install swift-lsp@claude-plugins-official 2>/dev/null || true
claude plugins disable typescript-lsp@claude-plugins-official 2>/dev/null || true
claude plugins disable swift-lsp@claude-plugins-official 2>/dev/null || true

# 불필요 플러그인 비활성화
claude plugins disable explanatory-output-style@claude-plugins-official 2>/dev/null || true

echo ""
echo "=== 수동 설정 필요 ==="
echo "CodeRabbit API 키 (무료 tier 가능):"
echo '  export CODERABBIT_API_KEY="your-key"  # ~/.zshrc에 추가'
echo "  키 발급: https://app.coderabbit.ai → API Keys"
echo ""
echo "=== 완료 ==="
echo "프로젝트에서 /vibe-init 을 실행하세요."
