# PotPlayer OpenRouter Subtitle Translator

PotPlayer subtitle translation extension for the [OpenRouter](https://openrouter.ai/) Chat Completions API.

Korean documentation: [README.ko.md](README.ko.md)

This project is based on [potplayer-lmstudio-translate](https://github.com/hvboq/potplayer-lmstudio-translate) and keeps its subtitle markup protection, quality retry, and in-memory cache behavior.

## Features

- Calls `POST https://openrouter.ai/api/v1/chat/completions` directly; no SDK or companion process is required.
- Accepts any OpenRouter chat model ID, or uses the account default when the model field is blank.
- Sends the API key as a Bearer token from PotPlayer's login dialog instead of embedding it in source code.
- Uses the current `max_completion_tokens` request field.
- Preserves HTML tags and ASS/SSA override blocks with temporary placeholders.
- Detects explanatory wrappers, Markdown, URL-encoded output, and damaged placeholders and can retry within a configurable limit (once by default).
- Caches repeated subtitles in memory to avoid duplicate API calls.
- Optionally denies providers that collect data and/or requires Zero Data Retention endpoints.
- Supports optional OpenRouter app-attribution headers.
- Installs beside the LM Studio translator, so the two extensions can coexist.

## Requirements

- PotPlayer on Windows.
- An [OpenRouter API key](https://openrouter.ai/keys).
- An OpenRouter account default model or a model ID from the [model catalog](https://openrouter.ai/models).
- Sufficient credits when using paid models.

## Install

If you downloaded the release ZIP, extract every file first. Then run PowerShell as administrator from the extracted or repository folder:

```powershell
.\install_openrouter_translator.ps1
```

The first installation creates:

```text
C:\Program Files\DAUM\PotPlayer\Extension\Subtitle\Translate\SubtitleTranslate - OpenRouter.as
```

When that OpenRouter file already exists, the installer backs it up before replacing it:

```text
SubtitleTranslate - OpenRouter.as.bak-codex-yyyyMMdd-HHmmssfff-xxxxxxxx
```

The installer does not replace `SubtitleTranslate - LM Studio.as`. Restart PotPlayer after installation.

You can also copy `SubtitleTranslate - OpenRouter.as` into PotPlayer's `Extension\Subtitle\Translate` directory manually.

For a portable, non-default, or 32-bit PotPlayer installation, pass the exact target file path:

```powershell
.\install_openrouter_translator.ps1 `
  -DestinationPath "D:\PotPlayer\Extension\Subtitle\Translate\SubtitleTranslate - OpenRouter.as"
```

The installer also accepts `-SourcePath` and `-LogPath`. Source, destination, and log must be different file paths. If Windows blocks a downloaded script, review it first and then run `Unblock-File -LiteralPath .\install_openrouter_translator.ps1`.

To roll back, copy a chosen `.bak-codex-*` backup over `SubtitleTranslate - OpenRouter.as` as administrator. To uninstall only this extension, remove `SubtitleTranslate - OpenRouter.as`; the LM Studio and built-in translators are separate files.

## OpenRouter Setup in PotPlayer

1. Create an API key at <https://openrouter.ai/keys>.
2. In PotPlayer, select the `OpenRouter translate` subtitle translation extension.
3. Open the extension login dialog.
4. Enter a model ID in the first field, or leave it blank to use the default configured for your OpenRouter account.
5. Enter the API key in the second field.

Model field examples:

```text
openrouter/free
openrouter/auto
provider/model-slug
```

`openrouter/free` routes among currently available free models and can have stricter limits. `openrouter/auto` selects a model automatically and may use paid models. A specific `provider/model-slug` gives more predictable cost and translation behavior. OpenRouter's catalog changes over time, so verify model availability and pricing before use.

The extension also accepts `model=provider/model-slug` in the model field for convenience.

## Cost and Key Safety

Each uncached subtitle normally sends one API request. When `EnableQualityRetry` is enabled, malformed output can cause up to `MaxQualityRetries` additional requests (one additional request by default). OpenRouter or the selected provider can bill every request.

The subtitle text and translation prompt leave your computer and are sent to OpenRouter and an upstream model provider. The per-request provider privacy restrictions are both disabled by default; review the privacy controls below and your OpenRouter account settings before translating sensitive subtitles.

The API key is not committed in this repository, but it is entered into PotPlayer's login settings and held by the extension while active. Do not treat a shared Windows account or PotPlayer profile as a secure secret store. Revoke exposed keys immediately from the OpenRouter key settings page.

## Configuration

User-editable defaults live near the top of `SubtitleTranslate - OpenRouter.as`:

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

Notes:

- Leave `DefaultModel` empty to use the OpenRouter account default when the login model field is also blank.
- `ProtectSubtitleMarkup` protects up to 128 tags such as `<i>`, `</font>`, and `{\\an8}` before translation and restores them afterward. If a single subtitle exceeds that limit, the extension aborts the request instead of sending later tags unprotected.
- `EnableQualityRetry` can issue up to `MaxQualityRetries` extra billable requests when output formatting appears damaged (one by default, clamped to `0`–`5`).
- `EnableSubtitleCache` reuses results for the same model, privacy settings, languages, and subtitle text until logout or extension reload (`MaxCacheItems` is clamped to `0`–`4096`).
- Enable `DebugMode` only while troubleshooting. API errors can then appear as subtitle text; active API keys, `sk-or-...` keys, `Authorization` / `Proxy-Authorization` / `Bearer` credentials, URL userinfo, and secret query/header values are redacted.
- Increase `RequestTimeoutMs` if the selected model is slow (clamped to `1000`–`300000` ms when positive).
- Keep `OpenRouterEndpoint` on the official HTTPS URL. By default, only `https://openrouter.ai` (and `*.openrouter.ai`) endpoints without credentials, query strings, or fragments are accepted (`AllowCustomEndpointHost = false`). Only set `AllowCustomEndpointHost = true` if you intentionally route through a trusted HTTPS proxy.

### Provider Privacy Controls

Set either option to `true` if required:

```angelscript
bool DenyProviderDataCollection = true;
bool RequireZeroDataRetention = true;
```

These produce OpenRouter's `provider.data_collection = "deny"` and `provider.zdr = true` routing constraints. Stricter constraints can reduce the available provider pool and cause a request to fail when no matching endpoint is available.

Both options default to `false`. OpenRouter account-level privacy settings and each upstream provider's policy can also affect data handling.

### Optional App Attribution

OpenRouter accepts optional `HTTP-Referer` and `X-OpenRouter-Title` headers. They are disabled by default because this repository has no confirmed public URL. To enable attribution, set both values to your real public project URL and title:

```angelscript
string AppReferer = "https://github.com/owner/repository";
string AppTitle = "PotPlayer OpenRouter Translate";
```

## Build Release Zip

```powershell
.\build_release.ps1
```

Output:

```text
dist\potplayer-openrouter-translate.zip
```

The zip contains:

- `SubtitleTranslate - OpenRouter.as`
- `install_openrouter_translator.ps1`
- `build_release.ps1`
- `README.md`
- `README.ko.md`
- `LICENSE`

## Troubleshooting

### Login fails

- The API key field is required; the model field is optional.
- Create or replace a key at <https://openrouter.ai/keys>.
- Do not include `Bearer ` before the key.

### Nothing is translated

- Confirm the model ID exists in the current OpenRouter catalog.
- Confirm the account has enough credits for the selected model.
- If the model field is blank, confirm an account default model is configured.
- Restart PotPlayer after replacing the extension file.
- Temporarily set `DebugMode = true` to display the API error returned by OpenRouter.

Common OpenRouter errors include invalid credentials (`401`), insufficient credits (`402`), rate limits (`429`), provider failures (`502`), and no available provider matching the routing constraints (`503`).

### Translation is too slow or expensive

- Choose a smaller, faster, or less expensive model.
- Keep `EnableSubtitleCache = true`.
- Disable `EnableQualityRetry` if avoiding every possible second request is more important than automatic output repair.
- Lower `RequestMaxCompletionTokens` for short subtitles.

### Subtitle tags are changed or removed

Keep `ProtectSubtitleMarkup = true`. The extension protects HTML tags and ASS/SSA override blocks with placeholders before sending the subtitle to the model.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).
