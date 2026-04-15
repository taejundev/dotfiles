# 프로필: NestJS

## 플러그인

공통 + 추가:
- typescript-lsp@claude-plugins-official → 활성화
- swift-lsp@claude-plugins-official → 비활성화

## 커뮤니티 스킬

```bash
npx skills add Kadajett/agent-nestjs-skills --yes
```

## hooks (.claude/settings.json)

```json
{
  "hooks": {
    "PreCommit": [
      {
        "type": "command",
        "command": "npx tsc --noEmit && npx eslint . && npx jest --silent"
      }
    ]
  }
}
```

## AGENTS.md 핵심 제약

- Modular architecture (module/controller/service/dto)
- Dependency injection via NestJS DI container
- Validation via class-validator + class-transformer
- Authentication via Passport + JWT

## .claude/rules/ 초기 항목

proactive-checks.md (공통, react-native.md와 동일)
