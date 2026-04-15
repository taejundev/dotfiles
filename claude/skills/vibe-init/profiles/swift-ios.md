# 프로필: Swift iOS

## 플러그인

공통 + 추가:
- swift-lsp@claude-plugins-official → 활성화
- typescript-lsp@claude-plugins-official → 비활성화

## 커뮤니티 스킬

```bash
npx skills add twostraws/swift-agent-skills --yes
```

## hooks (.claude/settings.json)

```json
{
  "hooks": {
    "PreCommit": [
      {
        "type": "command",
        "command": "swift build 2>&1 | head -20 && swift test --quiet"
      }
    ]
  }
}
```

## AGENTS.md 핵심 제약

- Swift 6+ strict concurrency
- SwiftUI preferred over UIKit for new views
- async/await preferred over completion handlers
- Minimum iOS version: specify in project settings

## .claude/rules/ 초기 항목

proactive-checks.md (공통, react-native.md와 동일)
