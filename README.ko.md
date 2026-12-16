# PotPlayer OpenRouter 자막 번역 확장

[OpenRouter](https://openrouter.ai/) Chat Completions API를 사용하는 PotPlayer 실시간 자막 번역 확장입니다.

이 프로젝트는 [potplayer-lmstudio-translate](https://github.com/hvboq/potplayer-lmstudio-translate)를 기반으로 만들었으며, 기존의 자막 태그 보호·품질 재시도·메모리 캐시 기능을 유지합니다.

## 주요 기능

- 별도 SDK나 보조 프로그램 없이 `POST https://openrouter.ai/api/v1/chat/completions` 직접 호출
- 모든 OpenRouter 채팅 모델 ID 지원
- 모델 칸을 비우면 OpenRouter 계정의 기본 모델 사용
- API 키를 소스에 넣지 않고 PotPlayer 로그인 창에서 Bearer 토큰으로 입력
- 최신 `max_completion_tokens` 요청 필드 사용
- HTML 태그와 ASS/SSA 제어 블록을 임시 토큰으로 보호
- 설명문, Markdown, URL 인코딩 출력, 손상된 보호 토큰을 감지해 설정한 횟수 안에서 재시도(기본 1회)
- 반복 자막 메모리 캐시로 중복 호출과 비용 감소
- 제공자 데이터 수집 거부와 Zero Data Retention(ZDR) 라우팅 선택 지원
- OpenRouter 앱 귀속 헤더 선택 지원
- LM Studio 번역 확장과 나란히 설치 가능

## 요구 사항

- Windows용 PotPlayer
- [OpenRouter API 키](https://openrouter.ai/keys)
- OpenRouter 계정 기본 모델 또는 [모델 목록](https://openrouter.ai/models)의 모델 ID
- 유료 모델을 사용할 경우 충분한 크레딧

## 설치

릴리즈 ZIP을 받았다면 먼저 모든 파일을 압축 해제하세요. 그다음 압축을 푼 폴더 또는 저장소 폴더에서 PowerShell을 관리자 권한으로 실행합니다.

```powershell
.\install_openrouter_translator.ps1
```

처음 설치하면 다음 파일을 새로 만듭니다.

```text
C:\Program Files\DAUM\PotPlayer\Extension\Subtitle\Translate\SubtitleTranslate - OpenRouter.as
```

기존 OpenRouter 확장 파일이 있으면 교체 전에 자동 백업합니다.

```text
SubtitleTranslate - OpenRouter.as.bak-codex-yyyyMMdd-HHmmssfff-xxxxxxxx
```

설치기는 `SubtitleTranslate - LM Studio.as`를 건드리지 않습니다. 설치 후 PotPlayer를 재시작하세요.

원한다면 `SubtitleTranslate - OpenRouter.as`를 PotPlayer의 `Extension\Subtitle\Translate` 폴더에 직접 복사해도 됩니다.

포터블·사용자 지정·32비트 PotPlayer를 사용한다면 정확한 대상 파일 경로를 지정하세요.

```powershell
.\install_openrouter_translator.ps1 `
  -DestinationPath "D:\PotPlayer\Extension\Subtitle\Translate\SubtitleTranslate - OpenRouter.as"
```

설치기는 `-SourcePath`, `-LogPath`도 지원합니다. 원본·대상·로그는 서로 다른 파일 경로여야 합니다. Windows가 다운로드한 스크립트를 차단하면 먼저 내용을 검토한 뒤 `Unblock-File -LiteralPath .\install_openrouter_translator.ps1`를 실행하세요.

되돌리려면 관리자 PowerShell에서 원하는 `.bak-codex-*` 백업을 `SubtitleTranslate - OpenRouter.as` 위에 복사하세요. 이 확장만 제거하려면 `SubtitleTranslate - OpenRouter.as`를 삭제합니다. LM Studio 및 PotPlayer 기본 번역기는 별도 파일입니다.

## PotPlayer에서 OpenRouter 설정

1. <https://openrouter.ai/keys>에서 API 키를 만듭니다.
2. PotPlayer에서 `OpenRouter translate` 자막 번역 확장을 선택합니다.
3. 확장 로그인 창을 엽니다.
4. 첫 번째 칸에 모델 ID를 입력합니다. OpenRouter 계정 기본 모델을 쓰려면 비워 둡니다.
5. 두 번째 칸에 API 키를 입력합니다.

모델 칸 예시:

```text
openrouter/free
openrouter/auto
provider/model-slug
```

`openrouter/free`는 그때 사용 가능한 무료 모델 사이에서 라우팅하며 사용량 제한이 더 엄격할 수 있습니다. `openrouter/auto`는 모델을 자동 선택하며 유료 모델을 사용할 수 있습니다. 구체적인 `provider/model-slug`를 지정하면 비용과 번역 특성을 더 예측하기 쉽습니다. 모델 목록과 가격은 바뀔 수 있으므로 사용 전에 확인하세요.

편의를 위해 모델 칸에 `model=provider/model-slug` 형태로 입력해도 됩니다.

## 비용과 API 키 주의 사항

캐시에 없는 자막 한 줄은 보통 API 요청 한 번을 보냅니다. `EnableQualityRetry`가 켜져 있으면 출력이 비정상일 때 최대 `MaxQualityRetries`번 추가 요청할 수 있으며(기본 1번), OpenRouter 또는 선택한 제공자는 모든 요청을 과금할 수 있습니다.

자막 원문과 번역 프롬프트는 PC 밖으로 전송되어 OpenRouter와 상위 모델 제공자가 처리합니다. 요청별 제공자 개인정보 제한은 둘 다 기본으로 꺼져 있습니다. 민감한 자막을 번역하기 전에 아래 개인정보 설정과 OpenRouter 계정 설정을 확인하세요.

API 키는 이 저장소에 저장하지 않지만 PotPlayer 로그인 설정에 입력되고 확장이 활성화된 동안 메모리에 유지됩니다. 공유 Windows 계정이나 PotPlayer 프로필을 안전한 비밀 저장소로 간주하지 마세요. 키가 노출되었다면 OpenRouter 키 설정에서 즉시 폐기하세요.

## 주요 설정

`SubtitleTranslate - OpenRouter.as` 상단에서 기본값을 수정할 수 있습니다.

```angelscript
string OpenRouterEndpoint = "https://openrouter.ai/api/v1/chat/completions";
bool AllowCustomEndpointHost = false;
string DefaultModel = "";
string AppReferer = "";
string AppTitle = "";
string RequestTemperature = "0.2";
string RequestMaxCompletionTokens = "1024";
string RequestTopP = "0.9";
string RequestFrequencyPenalty = "0";
string RequestPresencePenalty = "0";
bool DenyProviderDataCollection = false;
bool RequireZeroDataRetention = false;
bool EnableRequestTimeout = true;
int RequestTimeoutMs = 30000;
bool DebugMode = false;
bool ProtectSubtitleMarkup = true;
bool EnableQualityRetry = true;
int MaxQualityRetries = 1;
bool EnableSubtitleCache = true;
int MaxCacheItems = 256;
```

설정 메모:

- 로그인 창의 모델 칸과 `DefaultModel`을 모두 비우면 OpenRouter 계정 기본 모델을 사용합니다.
- `ProtectSubtitleMarkup`은 `<i>`, `</font>`, `{\\an8}` 같은 태그를 한 자막당 최대 128개까지 번역 전에 보호하고 나중에 복원합니다. 한도를 넘으면 뒤쪽 태그를 보호 없이 보내지 않고 요청을 중단합니다.
- `EnableQualityRetry`는 출력 형식이 손상된 경우 최대 `MaxQualityRetries`번 추가 과금 가능한 요청을 보낼 수 있습니다(기본 1번, 최대 `5`회로 제한).
- `EnableSubtitleCache`는 모델·개인정보 설정·언어·자막 원문이 같으면 로그아웃 또는 확장 재로드 전까지 기존 결과를 사용합니다(`MaxCacheItems`는 `0`–`4096` 범위로 제한).
- `DebugMode`는 문제를 찾을 때만 켜세요. OpenRouter 오류가 자막으로 표시될 수 있으며, 활성 API 키·`sk-or-...` 키·`Authorization` / `Proxy-Authorization` / `Bearer` 인증 정보·URL 사용자 정보·비밀 쿼리/헤더 값은 `[REDACTED]`로 가립니다.
- 모델 응답이 느리다면 `RequestTimeoutMs`를 늘려 보세요(양수일 때 `1000`–`300000` ms 범위로 제한).
- `OpenRouterEndpoint`는 공식 HTTPS URL로 유지하세요. 기본값(`AllowCustomEndpointHost = false`)에서는 자격 증명·쿼리 문자열·프래그먼트가 없는 `https://openrouter.ai`(및 `*.openrouter.ai`) 엔드포인트만 허용합니다. 신뢰할 수 있는 HTTPS 프록시를 직접 사용하는 경우에만 `AllowCustomEndpointHost = true`로 바꾸세요.

### 제공자 개인정보 설정

필요한 옵션을 `true`로 바꿀 수 있습니다.

```angelscript
bool DenyProviderDataCollection = true;
bool RequireZeroDataRetention = true;
```

각각 OpenRouter의 `provider.data_collection = "deny"`, `provider.zdr = true` 라우팅 조건을 보냅니다. 조건이 엄격할수록 사용할 수 있는 제공자가 줄어들며, 일치하는 엔드포인트가 없을 때 요청이 실패할 수 있습니다.

두 옵션의 기본값은 모두 `false`입니다. OpenRouter 계정 수준 개인정보 설정과 각 상위 제공자의 정책도 데이터 처리에 영향을 줄 수 있습니다.

### 선택적 앱 귀속

OpenRouter는 선택적인 `HTTP-Referer`, `X-OpenRouter-Title` 헤더를 지원합니다. 이 저장소에는 아직 확인된 공개 URL이 없으므로 기본값에서는 보내지 않습니다. 귀속을 사용하려면 실제 공개 프로젝트 URL과 제목을 입력하세요.

```angelscript
string AppReferer = "https://github.com/owner/repository";
string AppTitle = "PotPlayer OpenRouter Translate";
```

## 릴리즈 zip 만들기

```powershell
.\build_release.ps1
```

출력:

```text
dist\potplayer-openrouter-translate.zip
```

zip에는 다음 파일이 들어갑니다.

- `SubtitleTranslate - OpenRouter.as`
- `install_openrouter_translator.ps1`
- `build_release.ps1`
- `README.md`
- `README.ko.md`
- `LICENSE`

## 문제 해결

### 로그인이 실패할 때

- API 키 칸은 필수이고 모델 칸은 선택 사항입니다.
- <https://openrouter.ai/keys>에서 키를 만들거나 교체하세요.
- 키 앞에 `Bearer `를 붙이지 마세요.

### 번역이 나오지 않을 때

- 모델 ID가 현재 OpenRouter 모델 목록에 존재하는지 확인하세요.
- 선택한 모델을 사용할 크레딧이 충분한지 확인하세요.
- 모델 칸을 비웠다면 계정 기본 모델이 설정되어 있는지 확인하세요.
- 확장 파일 교체 후 PotPlayer를 재시작하세요.
- `DebugMode = true`로 잠시 바꾸면 OpenRouter가 반환한 API 오류를 자막으로 확인할 수 있습니다.

대표적인 OpenRouter 오류는 잘못된 인증 정보(`401`), 크레딧 부족(`402`), 속도 제한(`429`), 제공자 장애(`502`), 라우팅 조건에 맞는 제공자 없음(`503`)입니다.

### 번역이 너무 느리거나 비쌀 때

- 더 작고 빠르거나 저렴한 모델을 선택하세요.
- `EnableSubtitleCache = true`를 유지하세요.
- 가능한 두 번째 요청을 모두 막는 것이 자동 복구보다 중요하면 `EnableQualityRetry`를 끄세요.
- 짧은 자막만 번역한다면 `RequestMaxCompletionTokens`를 낮추세요.

### 자막 태그가 바뀌거나 사라질 때

`ProtectSubtitleMarkup = true`를 유지하세요. HTML 태그와 ASS/SSA 제어 블록을 임시 토큰으로 바꾼 뒤 번역하고 원래 값으로 복원합니다.

## 라이선스

이 프로젝트는 MIT 라이선스로 배포됩니다. 자세한 내용은 [LICENSE](LICENSE)를 확인하세요.
