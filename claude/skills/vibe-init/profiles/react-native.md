# 프로필: React Native (Expo)

## 플러그인

공통 + 추가:
- typescript-lsp@claude-plugins-official → 활성화
- swift-lsp@claude-plugins-official → 비활성화

## 커뮤니티 스킬

```bash
npx skills add callstackincubator/agent-skills --yes
```

## hooks (.claude/settings.json)

```json
{
  "hooks": {
    "PreCommit": [
      {
        "type": "command",
        "command": "npx tsc --noEmit && npx expo lint && npx jest --silent"
      }
    ]
  }
}
```

## AGENTS.md 핵심 제약

- Development Build required (no Expo Go for native modules)
- iOS minimum version: specify in app.json
- iPhone/iPad orientation: specify in app.json

## .claude/rules/ 초기 항목

proactive-checks.md (공통):
```
코드 변경 시 능동적으로 확인할 것:
- 연동 상태: A를 바꾸면 B도 바꿔야 하는 곳이 모두 갱신되는가?
- 비동기 에러: Promise/async 체인에서 에러가 삼켜지는 경로가 없는가?
- 실패 격리: 한 모듈의 에러가 전체 앱을 죽이지 않는가?
- 하위 호환: 데이터 구조나 API를 바꿨다면 기존 데이터는 어떻게 되는가?
- 누적 연산: 반복 누적되는 수치 계산에서 오차가 전파되지 않는가?
```
