# korean-tts-skill

한국어 영상 원고를 **화면 자막**과 **TTS 대본**으로 나눠주는 AI 에이전트 스킬입니다.

숫자와 기호는 화면에 보이는 표기와 소리 내어 읽는 법이 다릅니다.

| 화면 자막 | TTS 대본 |
|---|---|
| 오후 2시, 금리가 4% 올랐습니다. | 오후 두 시, 금리가 사 퍼센트 올랐습니다. |
| 3번 말했다 / 3번 출구 | 세 번 말했다 / 삼 번 출구 |
| 6월 10일 | 유월 십 일 |

이 스킬은 뒤에 붙는 말과 문맥을 보고 고유어 수(한, 두, 세…)와 한자어 수(일, 이, 삼…) 중 맞는 읽기를 고르고, 영문·기호·단위까지 소리 나는 대로 풀어 TTS에 바로 넣을 수 있는 대본을 만듭니다.

> 초기 버전(v0.1)입니다. 결과는 음성으로 한 번 확인하세요.

## 무엇을 해주나요

- 원고를 화면 자막 / TTS 대본 대조표로 정리
- 복사용 TTS 대본 전문 제공
- 읽는 법이 갈리거나 고유명사 발음이 불확실하면 "확인 필요"로 따로 표시 (지어내서 확정하지 않음)
- 내용·어순·말투는 바꾸지 않음. 다듬으면 자연스러운 문장은 제안으로만 분리
- 소리 나는 대로 억지로 적지 않음 ("같이"를 "가치"로 쓰지 않음 — 연음은 TTS 엔진 몫)
- 검사 스크립트 `check.py`로 대본에 남은 숫자·영문·기호와 흔한 읽기 실수를 표시

## 설치

**한 줄 설치** (Node.js 필요, 설치할 도구를 선택)

```bash
npx skills add ko9ma7/korean-tts-skill -g
```

**Gemini CLI**

```bash
gemini skills install https://github.com/ko9ma7/korean-tts-skill.git --path skills/korean-tts-script
```

**직접 설치** (Claude Code, Codex, Gemini CLI, Antigravity, Muse Code)

```bash
git clone https://github.com/ko9ma7/korean-tts-skill.git
cd korean-tts-skill
sh install.sh                                          # Mac/Linux
powershell -ExecutionPolicy Bypass -File .\install.ps1  # Windows
```

직접 설치는 같은 이름의 기존 스킬 폴더를 덮어씁니다.

**Claude 웹/앱**: `skills/korean-tts-script` 폴더를 ZIP으로 묶어 claude.ai/plugins → Add → Upload plugin

## 사용

에이전트에게 원고를 주고 이렇게 말하면 됩니다.

> 이 대본 TTS용으로 바꿔줘

영상 대본, 음성 생성, 더빙, 내레이션 원고를 주면 "교정"이라는 말을 하지 않아도 스킬이 동작하도록 설명이 잡혀 있습니다.

## 구성

```
skills/korean-tts-script/
├── SKILL.md                  # 스킬 본문 (절차·원칙·출력 형식)
├── references/
│   └── reading-rules.md      # 읽기 규칙 (고유어/한자어 수, 기호, 영문, 예외)
└── scripts/
    └── check.py              # 대본 검사 스크립트
tests/
└── cases.md                  # 시험 문장과 기대 읽기
install.sh / install.ps1      # 직접 설치 스크립트
```

## 검사 스크립트

TTS 대본을 파일로 저장한 뒤 돌리면, 남은 숫자·영문·기호와 흔한 실수(예: "두 퍼센트", "육월")를 줄 번호와 함께 표시합니다. 고쳐주지는 않고, 판단은 문맥으로 합니다.

```bash
python skills/korean-tts-script/scripts/check.py 대본.txt
```

## 잘못 읽는 사례 제보

Issues에 원문, 나온 결과, 원하는 읽기를 적어주세요. 규칙에 반영하겠습니다.

## 라이선스

MIT
