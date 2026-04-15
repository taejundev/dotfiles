---
name: vibe-init
description: Use when setting up a new project for vibe coding, OR when setting up a new machine. For new machines, run the install script first. For new projects, this skill detects or asks the tech stack and sets up the appropriate profile.
---

# 바이브 코딩 프로젝트 초기화

## 새 머신인가?

`claude plugins list`에 superpowers가 없으면 → 먼저 install.sh 실행 안내.

---

## 프로젝트 세팅

### 1. 기술 스택 판별

프로젝트에 코드가 있으면 자동 감지:
- package.json에 `react-native` → **react-native** 프로필
- package.json에 `@nestjs/core` → **nestjs** 프로필
- *.xcodeproj 또는 Package.swift → **swift-ios** 프로필

코드가 없으면 질문:
"이 프로젝트의 기술 스택은? (react-native / nestjs / swift-ios / 기타)"

### 2. 프로필별 세팅

profiles/ 디렉토리에서 해당 프로필을 읽고 적용한다:
- `profiles/react-native.md`
- `profiles/nestjs.md`
- `profiles/swift-ios.md`

### 3. 공통 파일 생성

모든 프로필 공통:
```
CLAUDE.md                   지식 참조
AGENTS.md                   크로스 툴 팩트시트 (프로필별 내용)
.claude/settings.json       hooks (프로필별 명령)
.claude/rules/              프로젝트 고유 규칙 (빈 디렉토리)
docs/adr/                   ADR 디렉토리
docs/superpowers/specs/     설계 문서
docs/superpowers/plans/     구현 계획
```

### 4. .gitignore + README.md + 스택 감지

`.claude/settings.local.json` 추가.
README.md에 Development Setup 섹션 추가.
해당 스킬이 있으면 `/detect-stack` 실행.

### 5. 완료
