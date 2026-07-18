/*
	Real-time subtitle translation for PotPlayer using OpenRouter.
*/

// void OnInitialize()
// void OnFinalize()
// string GetTitle() 													-> get title for UI
// string GetVersion() 													-> get version for manage
// string GetDesc() 														-> get detail information
// string GetLoginTitle() 												-> get title for login dialog
// string GetLoginDesc() 												-> get desc for login dialog
// string GetUserText() 												-> get user text for login dialog
// string GetPasswordText() 											-> get password text for login dialog
// string ServerLogin(string User, string Pass) 							-> login
// void ServerLogout() 													-> logout
//------------------------------------------------------------------------------------------------
// array<string> GetSrcLangs() 											-> get source language
// array<string> GetDstLangs() 											-> get target language
// string Translate(string Text, string &in SrcLang, string &in DstLang) 	-> do translate

array<string> LangTable =
{
	"",
	"Albanian",
	"Arabic",
	"Armenian",
	"Awadhi",
	"Azerbaijani",
	"Bashkir",
	"Basque",
	"Belarusian",
	"Bengali",
	"Bhojpuri",
	"Bosnian",
	"Brazilian Portuguese",
	"Bulgarian",
	"Cantonese",
	"Catalan",
	"Chhattisgarhi",
	"Chinese",
	"Croatian",
	"Czech",
	"Danish",
	"Dogri",
	"Dutch",
	"English",
	"Estonian",
	"Faroese",
	"Finnish",
	"French",
	"Galician",
	"Georgian",
	"German",
	"Greek",
	"Gujarati",
	"Haryanvi",
	"Hebrew",
	"Hindi",
	"Hungarian",
	"Indonesian",
	"Irish",
	"Italian",
	"Japanese",
	"Javanese",
	"Kannada",
	"Kashmiri",
	"Kazakh",
	"Konkani",
	"Korean",
	"Kyrgyz",
	"Latvian",
	"Lithuanian",
	"Macedonian",
	"Maithili",
	"Malay",
	"Maltese",
	"Mandarin",
	"Mandarin Chinese",
	"Marathi",
	"Marwari",
	"Min Nan",
	"Moldovan",
	"Mongolian",
	"Montenegrin",
	"Nepali",
	"Norwegian",
	"Oriya",
	"Pashto",
	"Persian",
	"Polish",
	"Portuguese",
	"Punjabi",
	"Rajasthani",
	"Romanian",
	"Russian",
	"Sanskrit",
	"Santali",
	"Serbian",
	"Sindhi",
	"Sinhala",
	"Slovak",
	"Slovene",
	"Slovenian",
	"Spanish",
	"Swedish",
	"Turkish",
	"Ukrainian",
	"Urdu",
	"Uzbek",
	"Vietnamese",
	"Welsh"
};

string UserAgent = "PotPlayer-OpenRouter-Translate/1.0";

// User-editable defaults. Leave DefaultModel empty to use the OpenRouter
// account's configured default model. Never put an API key in this file.
string OpenRouterEndpoint = "https://openrouter.ai/api/v1/chat/completions";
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

array<string> ProtectionTokens =
{
	"__POT_TAG_A__",
	"__POT_TAG_B__",
	"__POT_TAG_C__",
	"__POT_TAG_D__",
	"__POT_TAG_E__",
	"__POT_TAG_F__",
	"__POT_TAG_G__",
	"__POT_TAG_H__",
	"__POT_TAG_I__",
	"__POT_TAG_J__",
	"__POT_TAG_K__",
	"__POT_TAG_L__",
	"__POT_TAG_M__",
	"__POT_TAG_N__",
	"__POT_TAG_O__",
	"__POT_TAG_P__",
	"__POT_TAG_Q__",
	"__POT_TAG_R__",
	"__POT_TAG_S__",
	"__POT_TAG_T__",
	"__POT_TAG_U__",
	"__POT_TAG_V__",
	"__POT_TAG_W__",
	"__POT_TAG_X__",
	"__POT_TAG_Y__",
	"__POT_TAG_Z__",
	"__POT_TAG_AA__",
	"__POT_TAG_AB__",
	"__POT_TAG_AC__",
	"__POT_TAG_AD__",
	"__POT_TAG_AE__",
	"__POT_TAG_AF__",
	"__POT_TAG_AG__",
	"__POT_TAG_AH__",
	"__POT_TAG_AI__",
	"__POT_TAG_AJ__",
	"__POT_TAG_AK__",
	"__POT_TAG_AL__",
	"__POT_TAG_AM__",
	"__POT_TAG_AN__",
	"__POT_TAG_AO__",
	"__POT_TAG_AP__",
	"__POT_TAG_AQ__",
	"__POT_TAG_AR__",
	"__POT_TAG_AS__",
	"__POT_TAG_AT__",
	"__POT_TAG_AU__",
	"__POT_TAG_AV__",
	"__POT_TAG_AW__",
	"__POT_TAG_AX__",
	"__POT_TAG_AY__",
	"__POT_TAG_AZ__",
	"__POT_TAG_BA__",
	"__POT_TAG_BB__",
	"__POT_TAG_BC__",
	"__POT_TAG_BD__",
	"__POT_TAG_BE__",
	"__POT_TAG_BF__",
	"__POT_TAG_BG__",
	"__POT_TAG_BH__",
	"__POT_TAG_BI__",
	"__POT_TAG_BJ__",
	"__POT_TAG_BK__",
	"__POT_TAG_BL__",
	"__POT_TAG_BM__",
	"__POT_TAG_BN__",
	"__POT_TAG_BO__",
	"__POT_TAG_BP__",
	"__POT_TAG_BQ__",
	"__POT_TAG_BR__",
	"__POT_TAG_BS__",
	"__POT_TAG_BT__",
	"__POT_TAG_BU__",
	"__POT_TAG_BV__",
	"__POT_TAG_BW__",
	"__POT_TAG_BX__",
	"__POT_TAG_BY__",
	"__POT_TAG_BZ__",
	"__POT_TAG_CA__",
	"__POT_TAG_CB__",
	"__POT_TAG_CC__",
	"__POT_TAG_CD__",
	"__POT_TAG_CE__",
	"__POT_TAG_CF__",
	"__POT_TAG_CG__",
	"__POT_TAG_CH__",
	"__POT_TAG_CI__",
	"__POT_TAG_CJ__",
	"__POT_TAG_CK__",
	"__POT_TAG_CL__",
	"__POT_TAG_CM__",
	"__POT_TAG_CN__",
	"__POT_TAG_CO__",
	"__POT_TAG_CP__",
	"__POT_TAG_CQ__",
	"__POT_TAG_CR__",
	"__POT_TAG_CS__",
	"__POT_TAG_CT__",
	"__POT_TAG_CU__",
	"__POT_TAG_CV__",
	"__POT_TAG_CW__",
	"__POT_TAG_CX__",
	"__POT_TAG_CY__",
	"__POT_TAG_CZ__",
	"__POT_TAG_DA__",
	"__POT_TAG_DB__",
	"__POT_TAG_DC__",
	"__POT_TAG_DD__",
	"__POT_TAG_DE__",
	"__POT_TAG_DF__",
	"__POT_TAG_DG__",
	"__POT_TAG_DH__",
	"__POT_TAG_DI__",
	"__POT_TAG_DJ__",
	"__POT_TAG_DK__",
	"__POT_TAG_DL__",
	"__POT_TAG_DM__",
	"__POT_TAG_DN__",
	"__POT_TAG_DO__",
	"__POT_TAG_DP__",
	"__POT_TAG_DQ__",
	"__POT_TAG_DR__",
	"__POT_TAG_DS__",
	"__POT_TAG_DT__",
	"__POT_TAG_DU__",
	"__POT_TAG_DV__",
	"__POT_TAG_DW__",
	"__POT_TAG_DX__"
};

string GetTitle()
{
	return "{$CP949=OpenRouter 번역$}{$CP950=OpenRouter 翻譯$}{$CP0=OpenRouter translate$}";
}

string GetVersion()
{
	return "1";
}

string GetDesc()
{
	return "https://openrouter.ai/";
}

string GetLoginTitle()
{
	return "OpenRouter settings";
}

string GetLoginDesc()
{
	return "Input an OpenRouter model ID (optional) and API key. A blank model uses your account default.";
}

string GetUserText()
{
	return "model (optional):";
}

string GetPasswordText()
{
	return "API key:";
}

string runtime_model;
string api_key;
string last_error;
array<string> CacheKeys;
array<string> CacheValues;

void ClearCache()
{
	while (CacheKeys.size() > 0) CacheKeys.removeAt(0);
	while (CacheValues.size() > 0) CacheValues.removeAt(0);
}

string DebugReturn(string message)
{
	if (!api_key.empty()) message.replace(api_key, "[redacted]");
	if (DebugMode) return "[OpenRouter translator] " + message;
	return "";
}

string BuildCacheKey(string text, string SrcLang, string DstLang)
{
	string dataPolicy = DenyProviderDataCollection ? "deny" : "allow";
	string zdrPolicy = RequireZeroDataRetention ? "zdr" : "default";
	return OpenRouterEndpoint + "\n" + runtime_model + "\n" + dataPolicy + "\n" + zdrPolicy + "\n" + SrcLang + "\n" + DstLang + "\n" + text;
}

string GetCachedTranslation(string key)
{
	if (!EnableSubtitleCache) return "";

	for (int i = 0, len = CacheKeys.size(); i < len; i++)
	{
		if (CacheKeys[i] == key) return CacheValues[i];
	}

	return "";
}

void PutCachedTranslation(string key, string value)
{
	if (!EnableSubtitleCache || key.empty() || value.empty()) return;

	for (int i = 0, len = CacheKeys.size(); i < len; i++)
	{
		if (CacheKeys[i] == key)
		{
			CacheValues[i] = value;
			return;
		}
	}

	while (CacheKeys.size() >= MaxCacheItems && CacheKeys.size() > 0)
	{
		CacheKeys.removeAt(0);
		CacheValues.removeAt(0);
	}

	CacheKeys.insertLast(key);
	CacheValues.insertLast(value);
}

string ProtectMarkup(string text, array<string> &inout protectedParts, bool &out protectionOverflow)
{
	protectionOverflow = false;
	if (!ProtectSubtitleMarkup) return text;

	string ret = "";
	int pos = 0;

	while (pos < text.length())
	{
		int htmlStart = text.find("<", pos);
		int assStart = text.find("{\\", pos);
		int start = -1;
		string closeMark = "";

		if (htmlStart >= 0 && (assStart < 0 || htmlStart < assStart))
		{
			start = htmlStart;
			closeMark = ">";
		}
		else if (assStart >= 0)
		{
			start = assStart;
			closeMark = "}";
		}

		if (start < 0)
		{
			ret += text.substr(pos);
			break;
		}

		if (protectedParts.size() >= ProtectionTokens.size())
		{
			protectionOverflow = true;
			break;
		}

		int end = text.find(closeMark, start);
		if (end < 0)
		{
			ret += text.substr(pos);
			break;
		}

		ret += text.substr(pos, start - pos);
		string token = ProtectionTokens[protectedParts.size()];
		protectedParts.insertLast(text.substr(start, end - start + 1));
		ret += token;
		pos = end + 1;
	}

	return ret;
}

string RestoreMarkup(string text, array<string> &in protectedParts)
{
	if (!ProtectSubtitleMarkup) return text;

	for (int i = 0, len = protectedParts.size(); i < len; i++)
	{
		text.replace(ProtectionTokens[i], protectedParts[i]);
	}

	return text;
}

bool HasInvalidProtectedTokens(string text, array<string> &in protectedParts)
{
	if (!ProtectSubtitleMarkup) return false;

	int searchStart = 0;
	for (int i = 0, len = protectedParts.size(); i < len; i++)
	{
		string token = ProtectionTokens[i];
		int pos = text.find(token, searchStart);
		if (pos < 0) return true;
		if (text.find(token, pos + token.length()) >= 0) return true;
		searchStart = pos + token.length();
	}

	for (int i = protectedParts.size(), len = ProtectionTokens.size(); i < len; i++)
	{
		if (text.find(ProtectionTokens[i]) >= 0) return true;
	}

	return false;
}

string ServerLogin(string User, string Pass)
{
	runtime_model = User;
	runtime_model.Trim();
	if (runtime_model.find("model=") == 0)
	{
		runtime_model = runtime_model.substr(6);
		runtime_model.Trim();
	}
	if (runtime_model.empty()) runtime_model = DefaultModel;

	api_key = Pass;
	api_key.Trim();
	api_key.replace("\r", "");
	api_key.replace("\n", "");
	ClearCache();

	if (api_key.empty()) return "fail";
	return "200 ok";
}

void ServerLogout()
{
	runtime_model = "";
	api_key = "";
	last_error = "";
	ClearCache();
}

array<string> GetSrcLangs()
{
	array<string> ret = LangTable;
	return ret;
}

array<string> GetDstLangs()
{
	array<string> ret = LangTable;
	ret.erase(0);
	return ret;
}

string EscapeJson(string text)
{
	text.replace("\\", "\\\\");
	text.replace("\"", "\\\"");
	text.replace("\x08", "\\b");
	text.replace("\x0C", "\\f");
	text.replace("\r", "\\r");
	text.replace("\n", "\\n");
	text.replace("\t", "\\t");
	return text;
}

string DecodeCommonUrlEscapes(string text)
{
	text.replace("%25", "%");
	text.replace("%09", "\t");
	text.replace("%0A", "\n");
	text.replace("%0a", "\n");
	text.replace("%0D", "\r");
	text.replace("%0d", "\r");
	text.replace("%20", " ");
	text.replace("%21", "!");
	text.replace("%22", "\"");
	text.replace("%23", "#");
	text.replace("%24", "$");
	text.replace("%26", "&");
	text.replace("%27", "'");
	text.replace("%28", "(");
	text.replace("%29", ")");
	text.replace("%2A", "*");
	text.replace("%2a", "*");
	text.replace("%2B", "+");
	text.replace("%2b", "+");
	text.replace("%2C", ",");
	text.replace("%2c", ",");
	text.replace("%2D", "-");
	text.replace("%2d", "-");
	text.replace("%2E", ".");
	text.replace("%2e", ".");
	text.replace("%2F", "/");
	text.replace("%2f", "/");
	text.replace("%3A", ":");
	text.replace("%3a", ":");
	text.replace("%3B", ";");
	text.replace("%3b", ";");
	text.replace("%3D", "=");
	text.replace("%3d", "=");
	text.replace("%3F", "?");
	text.replace("%3f", "?");
	text.replace("%40", "@");
	text.replace("%5B", "[");
	text.replace("%5b", "[");
	text.replace("%5C", "\\");
	text.replace("%5c", "\\");
	text.replace("%5D", "]");
	text.replace("%5d", "]");
	text.replace("%7B", "{");
	text.replace("%7b", "{");
	text.replace("%7D", "}");
	text.replace("%7d", "}");
	return text;
}

string BuildSendHeader()
{
	string header = "Content-Type: application/json\r\n";
	header += "accept: application/json\r\n";
	header += "Authorization: Bearer " + api_key + "\r\n";
	if (!AppReferer.empty()) header += "HTTP-Referer: " + AppReferer + "\r\n";
	if (!AppTitle.empty()) header += "X-OpenRouter-Title: " + AppTitle + "\r\n";
	return header;
}

string getChoiceContent(JsonValue root)
{
	if (root.isObject())
	{
		JsonValue choices = root["choices"];
		if (choices.isArray() && choices.size() > 0)
		{
			JsonValue choice = choices[0];
			if (choice.isObject())
			{
				JsonValue message = choice["message"];
				if (message.isObject())
				{
					JsonValue content = message["content"];
					if (content.isString()) return content.asString();
				}

				JsonValue text = choice["text"];
				if (text.isString()) return text.asString();

				JsonValue delta = choice["delta"];
				if (delta.isObject())
				{
					JsonValue deltaContent = delta["content"];
					if (deltaContent.isString()) return deltaContent.asString();
				}
			}
		}
	}

	return "";
}

string getErrorMessage(JsonValue root)
{
	if (!root.isObject()) return "";

	JsonValue error = root["error"];
	if (error.isObject())
	{
		JsonValue message = error["message"];
		if (message.isString()) return message.asString();
	}
	else if (error.isString())
	{
		return error.asString();
	}

	JsonValue choices = root["choices"];
	if (choices.isArray() && choices.size() > 0)
	{
		JsonValue choice = choices[0];
		if (choice.isObject())
		{
			JsonValue choiceError = choice["error"];
			if (choiceError.isObject())
			{
				JsonValue choiceMessage = choiceError["message"];
				if (choiceMessage.isString()) return choiceMessage.asString();
			}
			else if (choiceError.isString())
			{
				return choiceError.asString();
			}
		}
	}

	return "";
}

string getFinishReason(JsonValue root)
{
	if (root.isObject())
	{
		JsonValue choices = root["choices"];
		if (choices.isArray() && choices.size() > 0)
		{
			JsonValue choice = choices[0];
			if (choice.isObject())
			{
				JsonValue finishReason = choice["finish_reason"];
				if (finishReason.isString()) return finishReason.asString();
			}
		}
	}

	return "";
}

string BuildSystemPrompt(string langPrompt, bool retryMode)
{
	string prompt = langPrompt + " You are a professional subtitle translation engine. Translate only the visible subtitle text into the requested target language. Preserve the original meaning, tone, register, speaker personality, emotion, cultural nuance, humor, idioms, and scene context. Prefer natural, fluent target-language phrasing over literal word-for-word translation. Follow the grammar, punctuation, spacing, and writing conventions of the target language. Keep names, terms, numbers, symbols, and pre-existing non-source-language words unchanged when they should remain as-is. Preserve existing subtitle markup and control codes exactly, including HTML tags, font tags, bracketed effects, and ASS/SSA override blocks like {\\an8}; do not translate or rewrite tags and control codes. Preserve line breaks as much as possible. Never output URL-encoded tokens such as %20, %0A, %2C, %3F, or %5C; use normal spaces, punctuation, line breaks, and characters instead. Output only the translated subtitle text. Do not add explanations, comments, language labels, Markdown, wrapper quotes, or extra text. Do not censor the translation.";

	if (ProtectSubtitleMarkup)
	{
		prompt += " The source may contain placeholder tokens such as __POT_TAG_A__; copy every placeholder token exactly and do not translate, remove, split, or reorder it.";
	}

	if (retryMode)
	{
		prompt += " Retry with stricter formatting: return only the corrected translated subtitle text, preserve all placeholders exactly, and remove any explanatory prefix, Markdown, wrapper quote, or URL-encoded token.";
	}

	return prompt;
}

string BuildProviderOptions()
{
	if (!DenyProviderDataCollection && !RequireZeroDataRetention) return "";

	string provider = "\"provider\": {";
	bool hasValue = false;

	if (DenyProviderDataCollection)
	{
		provider += "\"data_collection\": \"deny\"";
		hasValue = true;
	}

	if (RequireZeroDataRetention)
	{
		if (hasValue) provider += ",";
		provider += "\"zdr\": true";
	}

	provider += "},";
	return provider;
}

string BuildPostBody(string systemPrompt, string userText)
{
	string modelStr = runtime_model.empty() ? "" : "\"model\": \"" + EscapeJson(runtime_model) + "\",";
	string paramsStr = "\"temperature\": " + RequestTemperature + ",\"max_completion_tokens\": " + RequestMaxCompletionTokens + ",\"top_p\": " + RequestTopP + ",\"frequency_penalty\": " + RequestFrequencyPenalty + ",\"presence_penalty\": " + RequestPresencePenalty + ",";
	return "{" + modelStr + BuildProviderOptions() + paramsStr + "\"stream\": false,\"messages\": [{ \"role\": \"system\", \"content\": \"" + EscapeJson(systemPrompt) + "\" },{ \"role\": \"user\", \"content\": \"" + EscapeJson(userText) + "\" }]}";
}

string SendTranslationRequest(string SendHeader, string systemPrompt, string userText)
{
	last_error = "";

	string Post = BuildPostBody(systemPrompt, userText);
	uintptr http = HostOpenHTTP(OpenRouterEndpoint, UserAgent, SendHeader, Post);
	if (http == 0)
	{
		last_error = "HTTP request failed: " + OpenRouterEndpoint;
		return "";
	}

	string json = HostGetContentHTTP(http);
	JsonReader Reader;
	JsonValue Root;
	string ret = "";

	if (Reader.parse(json, Root) && Root.isObject())
	{
		string error = getErrorMessage(Root);
		string finishReason = getFinishReason(Root);
		if (!error.empty())
		{
			last_error = "API error: " + error;
		}
		else if (finishReason == "error" || finishReason == "content_filter")
		{
			last_error = "OpenRouter stopped the response: " + finishReason;
		}
		else if (finishReason == "length")
		{
			last_error = "Translation was truncated. Increase RequestMaxCompletionTokens.";
		}
		else
		{
			ret = getChoiceContent(Root);
			if (ret.empty()) last_error = "No translation content in response.";
		}
	}
	else
	{
		last_error = "Could not parse JSON response.";
	}

	HostCloseHTTP(http);
	return ret;
}

string CleanTranslatedText(string ret)
{
	ret.replace("<br/>", "\n");
	ret.replace("<br />", "\n");
	ret.replace("<br  />", "\n");
	ret = DecodeCommonUrlEscapes(ret);
	ret.replace("\r\n", "\n");
	ret.replace("\r", "\n");
	ret.replace("\n\n", "\n");
	ret.replace("\n\n", "\n");
	ret.Trim();

	ret = HostRegExpRemove(ret, "^(Here is|Here's) [a-zA-Z ,]+:");
	return ret;
}

bool ContainsUrlEncodedToken(string text)
{
	if (text.find("%20") >= 0 || text.find("%0A") >= 0 || text.find("%0a") >= 0) return true;
	if (text.find("%0D") >= 0 || text.find("%0d") >= 0 || text.find("%2C") >= 0 || text.find("%2c") >= 0) return true;
	if (text.find("%3F") >= 0 || text.find("%3f") >= 0 || text.find("%5C") >= 0 || text.find("%5c") >= 0) return true;
	return false;
}

bool HasInstructionalWrapper(string text)
{
	string probe = text;
	probe.Trim();
	string lower = probe;
	lower.MakeLower();

	if (lower.find("here is") == 0 || lower.find("here's") == 0) return true;
	if (lower.find("translation:") == 0 || lower.find("translated text:") == 0) return true;
	if (lower.find("translated subtitle:") == 0 || lower.find("output:") == 0) return true;
	if (probe.find("```") >= 0) return true;
	return false;
}

bool NeedsQualityRetry(string raw, string cleaned, array<string> &in protectedParts)
{
	if (!EnableQualityRetry) return false;
	if (raw.empty() || cleaned.empty()) return false;

	if (ContainsUrlEncodedToken(raw)) return true;
	if (HasInstructionalWrapper(raw)) return true;
	if (HasInvalidProtectedTokens(raw, protectedParts)) return true;

	return false;
}

string Translate(string Text, string &in SrcLang, string &in DstLang)
{
	if (DebugMode) HostOpenConsole();
	if (api_key.empty()) return DebugReturn("API key is missing. Open the extension login dialog.");

	string SendHeader = BuildSendHeader();
	if (EnableRequestTimeout) HostIncTimeOut(RequestTimeoutMs);

	string cacheKey = BuildCacheKey(Text, SrcLang, DstLang);
	string cached = GetCachedTranslation(cacheKey);
	if (!cached.empty())
	{
		SrcLang = "UTF8";
		DstLang = "UTF8";
		return cached;
	}

	array<string> protectedParts;
	bool protectionOverflow = false;
	string requestText = ProtectMarkup(Text, protectedParts, protectionOverflow);
	if (protectionOverflow)
	{
		return DebugReturn("Subtitle contains too many markup fragments to protect safely.");
	}
	string langPrompt = (SrcLang.empty() ? "Translate the subtitle" : "Translate from " + SrcLang) + " to " + DstLang + ".";
	string raw = SendTranslationRequest(SendHeader, BuildSystemPrompt(langPrompt, false), requestText);
	string ret = raw.empty() ? "" : CleanTranslatedText(raw);

	if (NeedsQualityRetry(raw, ret, protectedParts))
	{
		for (int i = 0; i < MaxQualityRetries; i++)
		{
			string retryRaw = SendTranslationRequest(SendHeader, BuildSystemPrompt(langPrompt, true), requestText);
			string retryRet = retryRaw.empty() ? "" : CleanTranslatedText(retryRaw);

			if (!retryRet.empty())
			{
				raw = retryRaw;
				ret = retryRet;
				if (!NeedsQualityRetry(raw, ret, protectedParts)) break;
			}
		}
	}

	if (!ret.empty() && (HasInstructionalWrapper(ret) || ContainsUrlEncodedToken(ret) || HasInvalidProtectedTokens(ret, protectedParts)))
	{
		last_error = "Model output failed subtitle format validation.";
		ret = "";
	}

	if (ret.empty()) ret = DebugReturn(last_error);
	else
	{
		ret = RestoreMarkup(ret, protectedParts);
		SrcLang = "UTF8";
		DstLang = "UTF8";
		PutCachedTranslation(cacheKey, ret);
	}

	return ret;
}
