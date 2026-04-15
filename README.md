# dotfiles

Claude Code 바이브 코딩 글로벌 설정.

## 설치 (새 머신, 1회)

```bash
git clone https://github.com/<user>/dotfiles ~/Documents/dotfiles
bash ~/Documents/dotfiles/install.sh
```

## 포함 내용

```
claude/
  CLAUDE.md              글로벌 에이전트 지시 (작업 언어, 외부 검색)
  settings.json          attribution 비활성화
  skills/vibe-init/
    SKILL.md             프로젝트 초기화 스킬
    profiles/
      react-native.md    Expo + RN 프로필
      nestjs.md          NestJS 프로필
      swift-ios.md       Swift iOS 프로필
install.sh               심링크 + 플러그인 설치
```

## 사용

```bash
# 새 프로젝트
npx create-expo-app my-app && cd my-app
# Claude Code에서:
/vibe-init

# 기술 스택 자동 감지 또는 질문 → 프로필 적용
```

## 프로필별 차이

| | React Native | NestJS | Swift iOS |
|---|---|---|---|
| LSP | typescript-lsp | typescript-lsp | swift-lsp |
| 스킬 | callstack agent-skills | agent-nestjs-skills | swift-agent-skills |
| hooks | tsc + expo lint + jest | tsc + eslint + jest | swift build + swift test |
