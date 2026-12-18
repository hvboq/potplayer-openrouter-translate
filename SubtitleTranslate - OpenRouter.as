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

string ToAsciiLower(string text)
{
	string upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
	string lower = "abcdefghijklmnopqrstuvwxyz";
	string ret = "";
	for (int i = 0, len = text.length(); i < len; i++)
	{
		string ch = text.substr(i, 1);
		int idx = upper.find(ch);
		ret += (idx >= 0) ? lower.substr(idx, 1) : ch;
	}
	return ret;
}

bool IsControlChar(string ch)
{
	if (ch.length() != 1) return false;
	string nul = "\x00";
	if (nul.length() == 1 && ch == nul) return true;
	string controls = "\x01\x02\x03\x04\x05\x06\x07\x08\t\n\x0B\x0C\r\x0E\x0F\x10\x11\x12\x13\x14\x15\x16\x17\x18\x19\x1A\x1B\x1C\x1D\x1E\x1F\x7F";
	return controls.find(ch) >= 0;
}

bool ContainsControlChar(string text)
{
	for (int i = 0, len = text.length(); i < len; i++)
	{
		if (IsControlChar(text.substr(i, 1))) return true;
	}
	return false;
}

bool ContainsControlOrWhitespace(string text)
{
	for (int i = 0, len = text.length(); i < len; i++)
	{
		string ch = text.substr(i, 1);
		if (ch == " " || IsControlChar(ch)) return true;
	}
	return false;
}

string StripControlChars(string text)
{
	string ret = "";
	for (int i = 0, len = text.length(); i < len; i++)
	{
		string ch = text.substr(i, 1);
		if (!IsControlChar(ch)) ret += ch;
	}
	return ret;
}

int DigitValue(string ch)
{
	if (ch.length() != 1) return -1;
	string digits = "0123456789";
	return digits.find(ch);
}

bool IsAsciiAlphaNum(string ch)
{
	if (ch.length() != 1) return false;
	string chars = "abcdefghijklmnopqrstuvwxyz0123456789";
	return chars.find(ch) >= 0;
}

bool TryParseStrictPositiveInt(string text, int &out value)
{
	value = 0;
	int len = text.length();
	if (len == 0 || len > 9) return false;

	int firstDigit = DigitValue(text.substr(0, 1));
	if (firstDigit <= 0) return false;

	int num = firstDigit;
	for (int i = 1; i < len; i++)
	{
		int d = DigitValue(text.substr(i, 1));
		if (d < 0) return false;
		num = num * 10 + d;
	}

	value = num;
	return true;
}

bool TryParseStrictJsonNumber(string text, double &out value)
{
	value = 0.0;
	int len = text.length();
	if (len == 0 || len > 16) return false;

	int pos = 0;
	bool negative = false;
	if (text.substr(0, 1) == "-")
	{
		negative = true;
		pos = 1;
		if (pos >= len) return false;
	}

	int firstDigit = DigitValue(text.substr(pos, 1));
	if (firstDigit < 0) return false;

	double num = 0.0;
	if (firstDigit == 0)
	{
		pos++;
		if (pos < len && text.substr(pos, 1) != ".") return false;
	}
	else
	{
		while (pos < len)
		{
			int d = DigitValue(text.substr(pos, 1));
			if (d < 0) break;
			num = num * 10.0 + d;
			pos++;
		}
	}

	if (pos < len)
	{
		if (text.substr(pos, 1) != ".") return false;
		pos++;
		if (pos >= len) return false;

		double scale = 0.1;
		int fracDigits = 0;
		while (pos < len)
		{
			int d = DigitValue(text.substr(pos, 1));
			if (d < 0) return false;
			num += d * scale;
			scale *= 0.1;
			fracDigits++;
			pos++;
		}
		if (fracDigits == 0) return false;
	}

	if (pos != len) return false;
	value = negative ? -num : num;
	return true;
}

string SanitizeJsonNumber(string raw, string fallback, double minVal, double maxVal)
{
	string s = raw;
	s.Trim();
	if (s.empty()) return fallback;
	if (minVal >= 0.0 && s.substr(0, 1) == "-") return fallback;

	double val = 0.0;
	if (!TryParseStrictJsonNumber(s, val)) return fallback;
	if (val < minVal || val > maxVal) return fallback;
	return s;
}

string SanitizeJsonPositiveInt(string raw, string fallback, int minVal, int maxVal)
{
	string s = raw;
	s.Trim();
	int val = 0;
	if (!TryParseStrictPositiveInt(s, val)) return fallback;
	if (val < minVal || val > maxVal) return fallback;
	return s;
}

string AppendOptionalJsonNumber(string fieldName, string rawValue, string fallback, double minVal, double maxVal)
{
	string s = rawValue;
	s.Trim();
	if (s.empty()) return "";
	return "\"" + fieldName + "\": " + SanitizeJsonNumber(s, fallback, minVal, maxVal) + ",";
}

string AppendOptionalJsonPositiveInt(string fieldName, string rawValue, string fallback, int minVal, int maxVal)
{
	string s = rawValue;
	s.Trim();
	if (s.empty()) return "";
	return "\"" + fieldName + "\": " + SanitizeJsonPositiveInt(s, fallback, minVal, maxVal) + ",";
}

int GetEffectiveRequestTimeoutMs()
{
	if (RequestTimeoutMs <= 0) return 30000;
	if (RequestTimeoutMs < 1000) return 1000;
	if (RequestTimeoutMs > 300000) return 300000;
	return RequestTimeoutMs;
}

int GetEffectiveMaxQualityRetries()
{
	if (MaxQualityRetries <= 0) return 0;
	if (MaxQualityRetries > 5) return 5;
	return MaxQualityRetries;
}

int GetEffectiveMaxCacheItems()
{
	if (MaxCacheItems <= 0) return 0;
	if (MaxCacheItems > 4096) return 4096;
	return MaxCacheItems;
}

bool IsValidHostname(string hostLower)
{
	int len = hostLower.length();
	if (len == 0 || len > 253) return false;

	int labelLen = 0;
	string prevChar = "";
	for (int i = 0; i < len; i++)
	{
		string ch = hostLower.substr(i, 1);
		if (ch == ".")
		{
			if (labelLen == 0 || prevChar == "-") return false;
			labelLen = 0;
		}
		else if (IsAsciiAlphaNum(ch) || ch == "-")
		{
			if (labelLen == 0 && ch == "-") return false;
			labelLen++;
			if (labelLen > 63) return false;
		}
		else
		{
			return false;
		}
		prevChar = ch;
	}

	if (labelLen == 0 || prevChar == "-") return false;
	return true;
}

bool IsAllowedOpenRouterHost(string hostLower)
{
	if (hostLower == "openrouter.ai") return true;
	string suffix = ".openrouter.ai";
	int suffixLen = suffix.length();
	if (hostLower.length() > suffixLen && hostLower.substr(hostLower.length() - suffixLen) == suffix) return true;
	return false;
}

string NormalizeAndValidateEndpoint(string rawEndpoint)
{
	string url = rawEndpoint;
	url.Trim();
	if (url.length() <= 8) return "";
	if (ContainsControlOrWhitespace(url)) return "";
	if (url.find("\\") >= 0 || url.find("?") >= 0 || url.find("#") >= 0) return "";

	string scheme = ToAsciiLower(url.substr(0, 8));
	if (scheme != "https://") return "";

	int slashIdx = url.find("/", 8);
	string authority = slashIdx < 0 ? url.substr(8) : url.substr(8, slashIdx - 8);
	string path = slashIdx < 0 ? "" : url.substr(slashIdx);

	if (authority.empty() || authority.find("@") >= 0) return "";

	int colonIdx = authority.find(":");
	string host = colonIdx < 0 ? authority : authority.substr(0, colonIdx);
	string portPart = colonIdx < 0 ? "" : authority.substr(colonIdx + 1);
	if (colonIdx >= 0)
	{
		if (portPart.find(":") >= 0) return "";
		int port = 0;
		if (!TryParseStrictPositiveInt(portPart, port) || port < 1 || port > 65535) return "";
	}

	host = ToAsciiLower(host);
	if (!IsValidHostname(host)) return "";
	if (!AllowCustomEndpointHost && !IsAllowedOpenRouterHost(host)) return "";

	string pathLower = ToAsciiLower(path);
	if (pathLower.find("%00") >= 0 || pathLower.find("%0a") >= 0 || pathLower.find("%0d") >= 0) return "";
	if (pathLower.find("%2e") >= 0 || pathLower.find("%2f") >= 0 || pathLower.find("%5c") >= 0) return "";
	if (path.find("//") >= 0) return "";

	while (path.length() > 1 && path.substr(path.length() - 1, 1) == "/")
	{
		path = path.substr(0, path.length() - 1);
	}

	if (path == "/.." || path.find("/../") >= 0 || (path.length() >= 3 && path.substr(path.length() - 3) == "/..")) return "";
	if (path == "/." || path.find("/./") >= 0 || (path.length() >= 2 && path.substr(path.length() - 2) == "/.")) return "";

	if (path.empty() || path == "/") path = "/api/v1/chat/completions";
	else if (path == "/api/v1") path = "/api/v1/chat/completions";
	else if (path == "/v1") path = "/v1/chat/completions";

	string normalizedAuthority = host + (portPart.empty() ? "" : ":" + portPart);
	return "https://" + normalizedAuthority + path;
}

string SanitizeApiKey(string raw)
{
	string key = raw;
	key.Trim();
	if (key.empty() || ContainsControlOrWhitespace(key)) return "";
	return key;
}

string SanitizeHeaderValue(string raw)
{
	string value = raw;
	value.Trim();
	if (value.empty() || ContainsControlChar(value)) return "";
	return value;
}

string SanitizeRefererHeader(string raw)
{
	string value = raw;
	value.Trim();
	if (value.empty() || ContainsControlOrWhitespace(value) || value.find("\\") >= 0) return "";

	int prefixLen = 0;
	if (value.length() > 8)
	{
		string p8 = ToAsciiLower(value.substr(0, 8));
		if (p8 == "https://") prefixLen = 8;
	}
	if (prefixLen == 0 && value.length() > 7)
	{
		string p7 = ToAsciiLower(value.substr(0, 7));
		if (p7 == "http://") prefixLen = 7;
	}
	if (prefixLen == 0) return "";

	int authorityEnd = value.length();
	int slashIdx = value.find("/", prefixLen);
	int queryIdx = value.find("?", prefixLen);
	int hashIdx = value.find("#", prefixLen);
	if (slashIdx >= 0 && slashIdx < authorityEnd) authorityEnd = slashIdx;
	if (queryIdx >= 0 && queryIdx < authorityEnd) authorityEnd = queryIdx;
	if (hashIdx >= 0 && hashIdx < authorityEnd) authorityEnd = hashIdx;

	string authority = value.substr(prefixLen, authorityEnd - prefixLen);
	if (authority.empty() || authority.find("@") >= 0) return "";

	int colonIdx = authority.find(":");
	string host = colonIdx < 0 ? authority : authority.substr(0, colonIdx);
	string portPart = colonIdx < 0 ? "" : authority.substr(colonIdx + 1);
	if (colonIdx >= 0)
	{
		if (portPart.find(":") >= 0) return "";
		int port = 0;
		if (!TryParseStrictPositiveInt(portPart, port) || port < 1 || port > 65535) return "";
	}

	host = ToAsciiLower(host);
	if (!IsValidHostname(host)) return "";
	return value;
}

string GetEffectiveUserAgent()
{
	string ua = SanitizeHeaderValue(UserAgent);
	if (ua.empty()) return "PotPlayer-OpenRouter-Translate/1.0";
	return ua;
}

string SanitizeModelName(string raw, bool stripModelPrefix)
{
	string model = StripControlChars(raw);
	model.Trim();
	if (stripModelPrefix && ToAsciiLower(model).find("model=") == 0)
	{
		model = model.substr(6);
		model.Trim();
	}
	return model;
}

string SanitizeLangName(string raw)
{
	string lang = StripControlChars(raw);
	lang.Trim();
	return lang;
}

bool IsRedactionBoundary(string ch)
{
	return ch == " " || ch == "\t" || ch == "\r" || ch == "\n" || ch == "\"" || ch == "'" || ch == ";" || ch == "," || ch == "&" || ch == "?" || ch == "(" || ch == "[" || ch == "{" || ch == "<" || ch == "=" || ch == ":" || ch == "/" || ch == "\\";
}

bool IsSecretDelimiter(string ch)
{
	return ch == " " || ch == "\t" || ch == "\r" || ch == "\n" || ch == "\"" || ch == "'" || ch == ";" || ch == "," || ch == "&" || ch == "#" || ch == ")" || ch == "]" || ch == "}" || ch == ">" || ch == "\\";
}

bool IsAuthScheme(string tokenLower)
{
	return tokenLower == "bearer" || tokenLower == "basic" || tokenLower == "token" || tokenLower == "apikey" || tokenLower == "digest";
}

string ReplaceAllCaseInsensitive(string text, string needle, string replacement)
{
	if (text.empty() || needle.empty()) return text;

	string needleLower = ToAsciiLower(needle);
	string lower = ToAsciiLower(text);

	string ret = "";
	int pos = 0;
	int needleLen = needleLower.length();

	while (pos < text.length())
	{
		int idx = lower.find(needleLower, pos);
		if (idx < 0)
		{
			ret += text.substr(pos);
			break;
		}

		ret += text.substr(pos, idx - pos);
		ret += replacement;
		pos = idx + needleLen;
	}

	return ret;
}

string RedactTokenWithPrefix(string text, string prefixLower)
{
	if (text.empty() || prefixLower.empty()) return text;

	string mask = "[REDACTED]";
	string lower = ToAsciiLower(text);
	int pos = 0;
	int prefixLen = prefixLower.length();

	while (pos < text.length())
	{
		int idx = lower.find(prefixLower, pos);
		if (idx < 0) break;

		if (idx > 0 && !IsRedactionBoundary(text.substr(idx - 1, 1)))
		{
			pos = idx + prefixLen;
			continue;
		}

		int valueEnd = idx + prefixLen;
		while (valueEnd < text.length())
		{
			string ch = text.substr(valueEnd, 1);
			if (IsSecretDelimiter(ch)) break;
			valueEnd++;
		}

		if (valueEnd > idx + prefixLen)
		{
			string tail = valueEnd < text.length() ? text.substr(valueEnd) : "";
			text = text.substr(0, idx) + mask + tail;
			lower = ToAsciiLower(text);
			pos = idx + mask.length();
		}
		else
		{
			pos = idx + prefixLen;
		}
	}

	return text;
}

string RedactAfterPrefix(string text, string prefixLower, bool requireBoundary, bool preserveAuthScheme)
{
	if (text.empty() || prefixLower.empty()) return text;

	string mask = "[REDACTED]";
	string lower = ToAsciiLower(text);
	int pos = 0;
	int prefixLen = prefixLower.length();

	while (pos < text.length())
	{
		int idx = lower.find(prefixLower, pos);
		if (idx < 0) break;

		if (requireBoundary && idx > 0 && !IsRedactionBoundary(text.substr(idx - 1, 1)))
		{
			pos = idx + prefixLen;
			continue;
		}

		int valueStart = idx + prefixLen;
		while (valueStart < text.length())
		{
			string ch = text.substr(valueStart, 1);
			if (ch == " " || ch == "\t") valueStart++;
			else break;
		}

		if (valueStart < text.length())
		{
			string openQuote = text.substr(valueStart, 1);
			if (openQuote == "\"" || openQuote == "'")
			{
				valueStart++;
				while (valueStart < text.length())
				{
					string ch = text.substr(valueStart, 1);
					if (ch == " " || ch == "\t") valueStart++;
					else break;
				}
			}
		}

		if (preserveAuthScheme)
		{
			int schemeEnd = valueStart;
			while (schemeEnd < text.length())
			{
				string ch = text.substr(schemeEnd, 1);
				if (IsSecretDelimiter(ch)) break;
				schemeEnd++;
			}

			if (schemeEnd > valueStart && schemeEnd < text.length())
			{
				string nextCh = text.substr(schemeEnd, 1);
				if (nextCh == " " || nextCh == "\t")
				{
					string scheme = ToAsciiLower(text.substr(valueStart, schemeEnd - valueStart));
					if (IsAuthScheme(scheme))
					{
						valueStart = schemeEnd;
						while (valueStart < text.length())
						{
							string ch = text.substr(valueStart, 1);
							if (ch == " " || ch == "\t") valueStart++;
							else break;
						}

						if (valueStart < text.length())
						{
							string postSchemeQuote = text.substr(valueStart, 1);
							if (postSchemeQuote == "\"" || postSchemeQuote == "'")
							{
								valueStart++;
								while (valueStart < text.length())
								{
									string ch = text.substr(valueStart, 1);
									if (ch == " " || ch == "\t") valueStart++;
									else break;
								}
							}
						}
					}
				}
			}
		}

		if (valueStart + mask.length() <= text.length() && text.substr(valueStart, mask.length()) == mask)
		{
			pos = valueStart + mask.length();
			continue;
		}

		int valueEnd = valueStart;
		while (valueEnd < text.length())
		{
			string ch = text.substr(valueEnd, 1);
			if (IsSecretDelimiter(ch)) break;
			valueEnd++;
		}

		if (valueEnd > valueStart)
		{
			string tail = valueEnd < text.length() ? text.substr(valueEnd) : "";
			text = text.substr(0, valueStart) + mask + tail;
			lower = ToAsciiLower(text);
			pos = valueStart + mask.length();
		}
		else
		{
			pos = valueStart > idx ? valueStart : idx + 1;
		}
	}

	return text;
}

string RedactUrlUserInfo(string text)
{
	string mask = "[REDACTED]";
	int pos = 0;

	while (pos < text.length())
	{
		int schemeSep = text.find("://", pos);
		if (schemeSep < 0) break;

		int authorityStart = schemeSep + 3;
		int authorityEnd = authorityStart;
		while (authorityEnd < text.length())
		{
			string ch = text.substr(authorityEnd, 1);
			if (ch == "/" || ch == "?" || ch == "#" || ch == "\\" || IsSecretDelimiter(ch)) break;
			authorityEnd++;
		}

		string authority = text.substr(authorityStart, authorityEnd - authorityStart);
		int atIdx = -1;
		int searchPos = 0;
		while (searchPos < authority.length())
		{
			int found = authority.find("@", searchPos);
			if (found < 0) break;
			atIdx = found;
			searchPos = found + 1;
		}

		if (atIdx > 0)
		{
			int userInfoEnd = authorityStart + atIdx;
			string userInfo = text.substr(authorityStart, atIdx);
			if (userInfo != mask)
			{
				text = text.substr(0, authorityStart) + mask + text.substr(userInfoEnd);
				pos = authorityStart + mask.length() + 1;
				continue;
			}
		}

		pos = authorityEnd > schemeSep ? authorityEnd : schemeSep + 3;
	}

	return text;
}

string RedactSecrets(string message)
{
	if (message.empty()) return message;

	if (!api_key.empty())
	{
		message.replace(api_key, "[REDACTED]");
		if (api_key.length() >= 8)
		{
			message = ReplaceAllCaseInsensitive(message, api_key, "[REDACTED]");
		}

		string cleanedKey = StripControlChars(api_key);
		cleanedKey.Trim();
		if (!cleanedKey.empty() && cleanedKey != api_key)
		{
			message.replace(cleanedKey, "[REDACTED]");
			if (cleanedKey.length() >= 8)
			{
				message = ReplaceAllCaseInsensitive(message, cleanedKey, "[REDACTED]");
			}
		}
	}

	message = RedactUrlUserInfo(message);
	message = RedactTokenWithPrefix(message, "sk-or-");
	message = RedactAfterPrefix(message, "authorization:", true, true);
	message = RedactAfterPrefix(message, "\"authorization\":", true, true);
	message = RedactAfterPrefix(message, "'authorization':", true, true);
	message = RedactAfterPrefix(message, "proxy-authorization:", true, true);
	message = RedactAfterPrefix(message, "\"proxy-authorization\":", true, true);
	message = RedactAfterPrefix(message, "'proxy-authorization':", true, true);
	message = RedactAfterPrefix(message, "bearer ", true, false);
	message = RedactAfterPrefix(message, "bearer\t", true, false);
	message = RedactAfterPrefix(message, "x-api-key:", true, false);
	message = RedactAfterPrefix(message, "\"x-api-key\":", true, false);
	message = RedactAfterPrefix(message, "'x-api-key':", true, false);
	message = RedactAfterPrefix(message, "api-key:", true, false);
	message = RedactAfterPrefix(message, "\"api-key\":", true, false);
	message = RedactAfterPrefix(message, "'api-key':", true, false);
	message = RedactAfterPrefix(message, "api_key:", true, false);
	message = RedactAfterPrefix(message, "\"api_key\":", true, false);
	message = RedactAfterPrefix(message, "'api_key':", true, false);
	message = RedactAfterPrefix(message, "apikey:", true, false);
	message = RedactAfterPrefix(message, "\"apikey\":", true, false);
	message = RedactAfterPrefix(message, "'apikey':", true, false);
	message = RedactAfterPrefix(message, "x-auth-token:", true, false);
	message = RedactAfterPrefix(message, "\"x-auth-token\":", true, false);
	message = RedactAfterPrefix(message, "'x-auth-token':", true, false);
	message = RedactAfterPrefix(message, "access_token:", true, false);
	message = RedactAfterPrefix(message, "\"access_token\":", true, false);
	message = RedactAfterPrefix(message, "'access_token':", true, false);
	message = RedactAfterPrefix(message, "\"token\":", true, false);
	message = RedactAfterPrefix(message, "'token':", true, false);
	message = RedactAfterPrefix(message, "\"secret\":", true, false);
	message = RedactAfterPrefix(message, "'secret':", true, false);
	message = RedactAfterPrefix(message, "\"password\":", true, false);
	message = RedactAfterPrefix(message, "'password':", true, false);
	message = RedactAfterPrefix(message, "api_key=", true, false);
	message = RedactAfterPrefix(message, "apikey=", true, false);
	message = RedactAfterPrefix(message, "api-key=", true, false);
	message = RedactAfterPrefix(message, "access_token=", true, false);
	message = RedactAfterPrefix(message, "auth_token=", true, false);
	message = RedactAfterPrefix(message, "token=", true, false);
	message = RedactAfterPrefix(message, "key=", true, false);
	message = RedactAfterPrefix(message, "secret=", true, false);
	message = RedactAfterPrefix(message, "password=", true, false);
	message = RedactAfterPrefix(message, "passwd=", true, false);
	return message;
}

string DebugReturn(string message)
{
	if (DebugMode) return "[OpenRouter translator] " + RedactSecrets(message);
	return "";
}

string BuildCacheKey(string endpoint, string text, string SrcLang, string DstLang)
{
	string dataPolicy = DenyProviderDataCollection ? "deny" : "allow";
	string zdrPolicy = RequireZeroDataRetention ? "zdr" : "default";
	return endpoint + "\n" + runtime_model + "\n" + dataPolicy + "\n" + zdrPolicy + "\n" + SrcLang + "\n" + DstLang + "\n" + text;
}

string GetCachedTranslation(string key)
{
	if (!EnableSubtitleCache || GetEffectiveMaxCacheItems() <= 0) return "";

	for (int i = 0, len = CacheKeys.size(); i < len; i++)
	{
		if (CacheKeys[i] == key) return CacheValues[i];
	}

	return "";
}

void PutCachedTranslation(string key, string value)
{
	int maxItems = GetEffectiveMaxCacheItems();
	if (!EnableSubtitleCache || maxItems <= 0 || key.empty() || value.empty()) return;

	for (int i = 0, len = CacheKeys.size(); i < len; i++)
	{
		if (CacheKeys[i] == key)
		{
			CacheValues[i] = value;
			return;
		}
	}

	while (CacheKeys.size() >= maxItems && CacheKeys.size() > 0)
	{
		CacheKeys.removeAt(0);
		CacheValues.removeAt(0);
	}

	CacheKeys.insertLast(key);
	CacheValues.insertLast(value);
}

bool IsAsciiAlpha(string ch)
{
	if (ch.length() != 1) return false;
	string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
	return chars.find(ch) >= 0;
}

bool IsHtmlTagNameChar(string ch)
{
	if (ch.length() != 1) return false;
	string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_.-:";
	return chars.find(ch) >= 0;
}

int FindHtmlTagEnd(string text, int start)
{
	int len = text.length();
	if (start < 0 || start + 2 >= len || text.substr(start, 1) != "<") return -1;

	int i = start + 1;
	bool isClosing = false;
	if (text.substr(i, 1) == "/")
	{
		isClosing = true;
		i++;
		if (i >= len) return -1;
	}

	if (!IsAsciiAlpha(text.substr(i, 1))) return -1;
	i++;
	while (i < len && IsHtmlTagNameChar(text.substr(i, 1))) i++;
	if (i >= len) return -1;

	if (isClosing)
	{
		while (i < len)
		{
			string ws = text.substr(i, 1);
			if (ws == " " || ws == "\t") i++;
			else break;
		}
		if (i < len && text.substr(i, 1) == ">") return i;
		return -1;
	}

	string nextCh = text.substr(i, 1);
	if (nextCh == ">") return i;
	if (nextCh == "/")
	{
		if (i + 1 < len && text.substr(i + 1, 1) == ">") return i + 1;
		return -1;
	}
	if (nextCh != " " && nextCh != "\t") return -1;

	string quote = "";
	while (i < len)
	{
		string ch = text.substr(i, 1);
		if (ch == "\n" || ch == "\r") return -1;
		if (!quote.empty())
		{
			if (ch == quote) quote = "";
		}
		else
		{
			if (ch == "\"" || ch == "'") quote = ch;
			else if (ch == "<") return -1;
			else if (ch == ">") return i;
		}
		i++;
	}

	return -1;
}

int FindAssTagEnd(string text, int start)
{
	int len = text.length();
	if (start < 0 || start + 2 >= len || text.substr(start, 2) != "{\\") return -1;

	for (int i = start + 2; i < len; i++)
	{
		string ch = text.substr(i, 1);
		if (ch == "}") return i;
		if (ch == "{" || ch == "\n" || ch == "\r") return -1;
	}

	return -1;
}

string ProtectMarkup(string text, array<string> &inout protectedParts, array<string> &inout protectedTokens, bool &out protectionOverflow)
{
	protectionOverflow = false;
	if (!ProtectSubtitleMarkup) return text;

	string ret = "";
	int pos = 0;
	int len = text.length();
	int nextTokenIdx = 0;
	int tokenCount = ProtectionTokens.size();

	while (pos < len)
	{
		int htmlStart = text.find("<", pos);
		int assStart = text.find("{\\", pos);
		int start = -1;
		bool isHtml = false;

		if (htmlStart >= 0 && (assStart < 0 || htmlStart < assStart))
		{
			start = htmlStart;
			isHtml = true;
		}
		else if (assStart >= 0)
		{
			start = assStart;
			isHtml = false;
		}

		if (start < 0)
		{
			ret += text.substr(pos);
			break;
		}

		int end = isHtml ? FindHtmlTagEnd(text, start) : FindAssTagEnd(text, start);
		if (end < 0)
		{
			int skipLen = isHtml ? 1 : 2;
			ret += text.substr(pos, start - pos + skipLen);
			pos = start + skipLen;
			continue;
		}

		while (nextTokenIdx < tokenCount && text.find(ProtectionTokens[nextTokenIdx]) >= 0)
		{
			nextTokenIdx++;
		}

		if (nextTokenIdx >= tokenCount)
		{
			protectionOverflow = true;
			break;
		}

		ret += text.substr(pos, start - pos);
		string token = ProtectionTokens[nextTokenIdx];
		nextTokenIdx++;
		protectedParts.insertLast(text.substr(start, end - start + 1));
		protectedTokens.insertLast(token);
		ret += token;
		pos = end + 1;
	}

	return ret;
}

string RestoreMarkup(string text, array<string> &in protectedParts, array<string> &in protectedTokens)
{
	if (!ProtectSubtitleMarkup) return text;

	for (int i = 0, len = protectedParts.size(); i < len; i++)
	{
		text.replace(protectedTokens[i], protectedParts[i]);
	}

	return text;
}

bool HasInvalidProtectedTokens(string text, array<string> &in protectedTokens, string originalText)
{
	if (!ProtectSubtitleMarkup) return false;

	int searchStart = 0;
	int textLen = text.length();
	for (int i = 0, len = protectedTokens.size(); i < len; i++)
	{
		string token = protectedTokens[i];
		int pos = text.find(token, 0);
		if (pos < searchStart) return true;
		int nextSearch = pos + token.length();
		if (nextSearch < textLen && text.find(token, nextSearch) >= 0) return true;
		searchStart = nextSearch;
	}

	for (int i = 0, len = ProtectionTokens.size(); i < len; i++)
	{
		string candidate = ProtectionTokens[i];
		bool isUsed = false;
		for (int j = 0, ulen = protectedTokens.size(); j < ulen; j++)
		{
			if (protectedTokens[j] == candidate)
			{
				isUsed = true;
				break;
			}
		}
		if (!isUsed && text.find(candidate) >= 0 && originalText.find(candidate) < 0) return true;
	}

	return false;
}

bool HasTranslatableText(string requestText, array<string> &in protectedTokens)
{
	string visible = requestText;
	for (int i = 0, len = protectedTokens.size(); i < len; i++)
	{
		visible.replace(protectedTokens[i], "");
	}
	visible.Trim();
	return !visible.empty();
}

string ServerLogin(string User, string Pass)
{
	runtime_model = SanitizeModelName(User, true);
	if (runtime_model.empty()) runtime_model = SanitizeModelName(DefaultModel, false);

	api_key = SanitizeApiKey(Pass);
	last_error = "";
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

void OnFinalize()
{
	ServerLogout();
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
	string nul = "\x00";
	if (nul.length() == 1) text.replace(nul, "\\u0000");
	text.replace("\x01", "\\u0001");
	text.replace("\x02", "\\u0002");
	text.replace("\x03", "\\u0003");
	text.replace("\x04", "\\u0004");
	text.replace("\x05", "\\u0005");
	text.replace("\x06", "\\u0006");
	text.replace("\x07", "\\u0007");
	text.replace("\x08", "\\b");
	text.replace("\t", "\\t");
	text.replace("\n", "\\n");
	text.replace("\x0B", "\\u000b");
	text.replace("\x0C", "\\f");
	text.replace("\r", "\\r");
	text.replace("\x0E", "\\u000e");
	text.replace("\x0F", "\\u000f");
	text.replace("\x10", "\\u0010");
	text.replace("\x11", "\\u0011");
	text.replace("\x12", "\\u0012");
	text.replace("\x13", "\\u0013");
	text.replace("\x14", "\\u0014");
	text.replace("\x15", "\\u0015");
	text.replace("\x16", "\\u0016");
	text.replace("\x17", "\\u0017");
	text.replace("\x18", "\\u0018");
	text.replace("\x19", "\\u0019");
	text.replace("\x1A", "\\u001a");
	text.replace("\x1B", "\\u001b");
	text.replace("\x1C", "\\u001c");
	text.replace("\x1D", "\\u001d");
	text.replace("\x1E", "\\u001e");
	text.replace("\x1F", "\\u001f");
	return text;
}

string DecodeCommonUrlEscapes(string text)
{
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
	// Decode literal percent last so double-encoded tokens like %2520 are not decoded twice.
	text.replace("%25", "%");
	return text;
}

string BuildSendHeader()
{
	string safeKey = SanitizeApiKey(api_key);
	if (safeKey.empty()) return "";

	string header = "Content-Type: application/json\r\n";
	header += "accept: application/json\r\n";
	header += "Authorization: Bearer " + safeKey + "\r\n";

	string safeReferer = SanitizeRefererHeader(AppReferer);
	if (!safeReferer.empty()) header += "HTTP-Referer: " + safeReferer + "\r\n";

	string safeTitle = SanitizeHeaderValue(AppTitle);
	if (!safeTitle.empty()) header += "X-OpenRouter-Title: " + safeTitle + "\r\n";

	return header;
}

bool IsNonVisibleContentPartType(string rawType)
{
	string typeStr = ToAsciiLower(rawType);
	typeStr.Trim();
	if (typeStr.empty()) return false;
	if (typeStr == "refusal" || typeStr == "summary" || typeStr == "summary_text") return true;
	if (typeStr.find("thinking") >= 0 || typeStr.find("reasoning") >= 0 || typeStr.find("thought") >= 0) return true;
	return false;
}

string extractContentPart(JsonValue part, int depth)
{
	if (depth > 4) return "";
	if (part.isString()) return part.asString();

	if (part.isArray())
	{
		string joined = "";
		for (int i = 0, len = part.size(); i < len; i++)
		{
			joined += extractContentPart(part[i], depth + 1);
		}
		return joined;
	}

	if (part.isObject())
	{
		JsonValue partType = part["type"];
		if (partType.isString() && IsNonVisibleContentPartType(partType.asString()))
		{
			return "";
		}

		JsonValue textPart = part["text"];
		if (textPart.isString())
		{
			string textStr = textPart.asString();
			if (!textStr.empty()) return textStr;
		}
		else if (textPart.isObject())
		{
			JsonValue textValue = textPart["value"];
			if (textValue.isString())
			{
				string valStr = textValue.asString();
				if (!valStr.empty()) return valStr;
			}
		}

		return extractContentPart(part["content"], depth + 1);
	}

	return "";
}

string extractContentValue(JsonValue content)
{
	return extractContentPart(content, 0);
}

string getChoiceContent(JsonValue root)
{
	if (root.isObject())
	{
		JsonValue choices = root["choices"];
		if (choices.isArray())
		{
			for (int i = 0, len = choices.size(); i < len; i++)
			{
				JsonValue choice = choices[i];
				if (!choice.isObject()) continue;

				JsonValue message = choice["message"];
				if (message.isObject())
				{
					string content = extractContentValue(message["content"]);
					if (!content.empty()) return content;
				}

				JsonValue text = choice["text"];
				if (text.isString())
				{
					string textStr = text.asString();
					if (!textStr.empty()) return textStr;
				}

				JsonValue delta = choice["delta"];
				if (delta.isObject())
				{
					string deltaContent = extractContentValue(delta["content"]);
					if (!deltaContent.empty()) return deltaContent;
				}
			}
		}
	}

	return "";
}

string extractErrorObjectMessage(JsonValue errNode)
{
	if (errNode.isString())
	{
		string msg = errNode.asString();
		msg.Trim();
		return msg;
	}
	if (!errNode.isObject()) return "";

	JsonValue message = errNode["message"];
	if (message.isString())
	{
		string msg = message.asString();
		msg.Trim();
		if (!msg.empty()) return msg;
	}

	JsonValue metadata = errNode["metadata"];
	if (metadata.isObject())
	{
		JsonValue raw = metadata["raw"];
		if (raw.isString())
		{
			string rawMsg = raw.asString();
			rawMsg.Trim();
			if (!rawMsg.empty()) return rawMsg;
		}
	}

	JsonValue code = errNode["code"];
	if (code.isString())
	{
		string codeStr = code.asString();
		codeStr.Trim();
		if (!codeStr.empty()) return "error code " + codeStr;
	}
	else if (code.isInt())
	{
		return "error code " + formatInt(code.asInt());
	}

	JsonValue errType = errNode["type"];
	if (errType.isString())
	{
		string typeStr = errType.asString();
		typeStr.Trim();
		if (!typeStr.empty()) return typeStr;
	}

	return "";
}

string getErrorMessage(JsonValue root)
{
	if (!root.isObject()) return "";

	string errMsg = extractErrorObjectMessage(root["error"]);
	if (!errMsg.empty()) return errMsg;

	JsonValue choices = root["choices"];
	bool hasChoices = choices.isArray() && choices.size() > 0;
	if (hasChoices)
	{
		for (int i = 0, len = choices.size(); i < len; i++)
		{
			JsonValue choice = choices[i];
			if (choice.isObject())
			{
				string choiceErrMsg = extractErrorObjectMessage(choice["error"]);
				if (!choiceErrMsg.empty()) return choiceErrMsg;
			}
		}
	}
	else
	{
		JsonValue topMsg = root["message"];
		if (topMsg.isString())
		{
			string msg = topMsg.asString();
			msg.Trim();
			if (!msg.empty()) return msg;
		}

		JsonValue detail = root["detail"];
		if (detail.isString())
		{
			string detailMsg = detail.asString();
			detailMsg.Trim();
			if (!detailMsg.empty()) return detailMsg;
		}
	}

	return "";
}

string getFinishReason(JsonValue root)
{
	if (root.isObject())
	{
		JsonValue choices = root["choices"];
		if (choices.isArray())
		{
			for (int i = 0, len = choices.size(); i < len; i++)
			{
				JsonValue choice = choices[i];
				if (!choice.isObject()) continue;

				JsonValue finishReason = choice["finish_reason"];
				if (finishReason.isString())
				{
					string reason = ToAsciiLower(finishReason.asString());
					reason.Trim();
					if (!reason.empty()) return reason;
				}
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
	string safeModel = SanitizeModelName(runtime_model, false);
	string modelStr = safeModel.empty() ? "" : "\"model\": \"" + EscapeJson(safeModel) + "\",";
	string paramsStr =
		AppendOptionalJsonNumber("temperature", RequestTemperature, "0.2", 0.0, 2.0) +
		AppendOptionalJsonPositiveInt("max_completion_tokens", RequestMaxCompletionTokens, "1024", 1, 1000000) +
		AppendOptionalJsonNumber("top_p", RequestTopP, "0.9", 0.0, 1.0) +
		AppendOptionalJsonNumber("frequency_penalty", RequestFrequencyPenalty, "0", -2.0, 2.0) +
		AppendOptionalJsonNumber("presence_penalty", RequestPresencePenalty, "0", -2.0, 2.0);
	return "{" + modelStr + BuildProviderOptions() + paramsStr + "\"stream\": false,\"messages\": [{ \"role\": \"system\", \"content\": \"" + EscapeJson(systemPrompt) + "\" },{ \"role\": \"user\", \"content\": \"" + EscapeJson(userText) + "\" }]}";
}

string StripUtf8Bom(string text)
{
	if (text.length() >= 3 && text.substr(0, 3) == "\xEF\xBB\xBF")
	{
		return text.substr(3);
	}
	return text;
}

bool TryParseSseResponse(string body, bool isHttpError, int status, string &out content, string &out errOut)
{
	content = "";
	errOut = "";

	string normalized = body;
	normalized.replace("\r\n", "\n");
	normalized.replace("\r", "\n");

	string assembled = "";
	string lastFinishReason = "";
	bool parsedAnyChunk = false;
	JsonReader reader;

	int pos = 0;
	int len = normalized.length();
	while (pos < len)
	{
		int nl = normalized.find("\n", pos);
		string line = nl < 0 ? normalized.substr(pos) : normalized.substr(pos, nl - pos);
		pos = nl < 0 ? len : nl + 1;

		string probe = line;
		probe.Trim();
		if (probe.empty() || probe.substr(0, 1) == ":") continue;

		if (ToAsciiLower(probe).find("data:") != 0) continue;
		string payload = probe.substr(5);
		payload.Trim();
		if (payload.empty() || payload == "[DONE]") continue;

		JsonValue chunkRoot;
		if (!reader.parse(payload, chunkRoot) || !chunkRoot.isObject()) continue;
		parsedAnyChunk = true;

		string err = getErrorMessage(chunkRoot);
		if (!err.empty())
		{
			if (isHttpError) errOut = RedactSecrets("HTTP " + formatInt(status) + " API error: " + err);
			else errOut = RedactSecrets("API error: " + err);
			return true;
		}

		string finishReason = getFinishReason(chunkRoot);
		if (!finishReason.empty() && lastFinishReason != "error" && lastFinishReason != "content_filter" && lastFinishReason != "length")
		{
			lastFinishReason = finishReason;
		}

		string chunkContent = getChoiceContent(chunkRoot);
		if (!chunkContent.empty()) assembled += chunkContent;
	}

	if (!parsedAnyChunk) return false;

	if (isHttpError)
	{
		errOut = "HTTP error status: " + formatInt(status);
		return true;
	}
	if (lastFinishReason == "error" || lastFinishReason == "content_filter")
	{
		errOut = "OpenRouter stopped the response: " + lastFinishReason;
		return true;
	}
	if (lastFinishReason == "length")
	{
		errOut = "Translation was truncated. Increase RequestMaxCompletionTokens.";
		return true;
	}

	content = assembled;
	if (content.empty()) errOut = "No translation content in response.";
	return true;
}

string SendTranslationRequest(string endpoint, string SendHeader, string systemPrompt, string userText)
{
	last_error = "";

	string validatedEndpoint = NormalizeAndValidateEndpoint(endpoint);
	if (validatedEndpoint.empty())
	{
		last_error = AllowCustomEndpointHost ? "OpenRouterEndpoint is invalid. Use an HTTPS URL without credentials, query strings, or fragments." : "OpenRouterEndpoint is invalid. Use an HTTPS openrouter.ai URL without credentials, query strings, or fragments.";
		return "";
	}

	if (SendHeader.empty())
	{
		last_error = "API key is invalid or missing. Open the extension login dialog.";
		return "";
	}

	if (EnableRequestTimeout) HostIncTimeOut(GetEffectiveRequestTimeoutMs());

	string Post = BuildPostBody(systemPrompt, userText);
	uintptr http = HostOpenHTTP(validatedEndpoint, GetEffectiveUserAgent(), SendHeader, Post, true);
	if (http == 0)
	{
		last_error = RedactSecrets("HTTP request failed: " + validatedEndpoint);
		return "";
	}

	string json = StripUtf8Bom(HostGetContentHTTP(http));
	int status = HostGetStatusHTTP(http);
	HostCloseHTTP(http);

	JsonReader Reader;
	JsonValue Root;
	string ret = "";
	bool isHttpError = status > 0 && (status < 200 || status >= 300);

	if (Reader.parse(json, Root) && Root.isObject())
	{
		string error = getErrorMessage(Root);
		string finishReason = getFinishReason(Root);
		if (!error.empty())
		{
			if (isHttpError) last_error = RedactSecrets("HTTP " + formatInt(status) + " API error: " + error);
			else last_error = RedactSecrets("API error: " + error);
		}
		else if (isHttpError)
		{
			last_error = "HTTP error status: " + formatInt(status);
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
		string sseContent = "";
		string sseError = "";
		if (TryParseSseResponse(json, isHttpError, status, sseContent, sseError))
		{
			ret = sseContent;
			last_error = sseError;
		}
		else if (isHttpError)
		{
			last_error = "HTTP error status " + formatInt(status) + " (non-JSON response).";
		}
		else
		{
			last_error = "Could not parse JSON response.";
		}
	}

	return ret;
}

string StripThinkBlocks(string text)
{
	while (true)
	{
		string lower = ToAsciiLower(text);
		int start = lower.find("<think>");
		if (start < 0) break;

		int end = lower.find("</think>", start + 7);
		if (end < 0) break;

		int afterEnd = end + 8;
		string tail = afterEnd < text.length() ? text.substr(afterEnd) : "";
		text = text.substr(0, start) + tail;
	}
	return text;
}

bool HasUnclosedThinkBlock(string text)
{
	string lower = ToAsciiLower(text);
	return lower.find("<think>") >= 0 || lower.find("</think>") >= 0;
}

int FindHereIsWrapperEnd(string text, string dstLang)
{
	string lower = ToAsciiLower(text);

	int prefixLen = 0;
	if (lower.find("here is ") == 0) prefixLen = 8;
	else if (lower.find("here's ") == 0) prefixLen = 7;
	else return -1;

	int colonPos = lower.find(":", prefixLen);
	if (colonPos < 0) return -1;

	int nlPos = lower.find("\n", prefixLen);
	if (nlPos >= 0 && nlPos < colonPos) return -1;
	int crPos = lower.find("\r", prefixLen);
	if (crPos >= 0 && crPos < colonPos) return -1;

	if (colonPos - prefixLen > 80) return -1;

	string allowedChars = "abcdefghijklmnopqrstuvwxyz ,-'";
	string header = lower.substr(prefixLen, colonPos - prefixLen);
	for (int i = 0, len = header.length(); i < len; i++)
	{
		if (allowedChars.find(header.substr(i, 1)) < 0) return -1;
	}

	header.Trim();
	bool hasWrapperWord =
		header.find("translat") >= 0 ||
		header.find("subtitle") >= 0 ||
		header.find("caption") >= 0 ||
		header.find("output") >= 0 ||
		header.find("version") >= 0;

	if (!hasWrapperWord && !dstLang.empty())
	{
		string lowerDst = ToAsciiLower(dstLang);
		lowerDst.Trim();
		if (!lowerDst.empty() && (header == lowerDst || header == "the " + lowerDst || header == "your " + lowerDst))
		{
			hasWrapperWord = true;
		}
	}

	if (!hasWrapperWord) return -1;
	return colonPos + 1;
}

string CleanTranslatedText(string ret, string dstLang = "")
{
	ret = StripThinkBlocks(ret);
	ret.replace("<br/>", "\n");
	ret.replace("<br />", "\n");
	ret.replace("<br  />", "\n");
	ret = DecodeCommonUrlEscapes(ret);
	ret.replace("\r\n", "\n");
	ret.replace("\r", "\n");
	ret.Trim();

	int wrapperEnd = FindHereIsWrapperEnd(ret, dstLang);
	if (wrapperEnd > 0)
	{
		ret = wrapperEnd < ret.length() ? ret.substr(wrapperEnd) : "";
		ret.Trim();
	}

	while (ret.find("\n\n") >= 0) ret.replace("\n\n", "\n");
	ret.Trim();
	return ret;
}

bool ContainsUrlEncodedToken(string text)
{
	if (text.find("%20") >= 0 || text.find("%0A") >= 0 || text.find("%0a") >= 0) return true;
	if (text.find("%0D") >= 0 || text.find("%0d") >= 0 || text.find("%2C") >= 0 || text.find("%2c") >= 0) return true;
	if (text.find("%3F") >= 0 || text.find("%3f") >= 0 || text.find("%5C") >= 0 || text.find("%5c") >= 0) return true;
	return false;
}

bool HasInstructionalWrapper(string text, string dstLang = "")
{
	string probe = text;
	probe.Trim();
	if (HasUnclosedThinkBlock(probe)) return true;

	string lower = ToAsciiLower(probe);

	if (FindHereIsWrapperEnd(probe, dstLang) > 0) return true;
	if (lower.find("translation:") == 0 || lower.find("translated text:") == 0) return true;
	if (lower.find("translated subtitle:") == 0 || lower.find("output:") == 0) return true;
	if (probe.find("```") >= 0) return true;
	return false;
}

bool IsInvalidCleanedOutput(string cleaned, array<string> &in protectedTokens, string originalText, string dstLang)
{
	if (cleaned.empty()) return true;
	if (!HasTranslatableText(cleaned, protectedTokens)) return true;
	if (HasInstructionalWrapper(cleaned, dstLang)) return true;
	if (ContainsUrlEncodedToken(cleaned)) return true;
	if (HasInvalidProtectedTokens(cleaned, protectedTokens, originalText)) return true;
	return false;
}

bool NeedsQualityRetry(string raw, string cleaned, array<string> &in protectedTokens, string originalText, string dstLang)
{
	if (!EnableQualityRetry) return false;
	if (raw.empty()) return false;
	if (IsInvalidCleanedOutput(cleaned, protectedTokens, originalText, dstLang)) return true;

	string rawVisible = StripThinkBlocks(raw);
	if (ContainsUrlEncodedToken(rawVisible)) return true;
	if (HasInstructionalWrapper(rawVisible, dstLang)) return true;
	if (HasInvalidProtectedTokens(rawVisible, protectedTokens, originalText)) return true;

	return false;
}

string Translate(string Text, string &in SrcLang, string &in DstLang)
{
	if (DebugMode) HostOpenConsole();
	if (api_key.empty()) return DebugReturn("API key is missing. Open the extension login dialog.");

	string endpoint = NormalizeAndValidateEndpoint(OpenRouterEndpoint);
	if (endpoint.empty())
	{
		return DebugReturn(AllowCustomEndpointHost ? "OpenRouterEndpoint is invalid. Use an HTTPS URL without credentials, query strings, or fragments." : "OpenRouterEndpoint is invalid. Use an HTTPS openrouter.ai URL without credentials, query strings, or fragments.");
	}

	string SendHeader = BuildSendHeader();
	if (SendHeader.empty())
	{
		return DebugReturn("API key is invalid. Re-enter a valid key without spaces or control characters.");
	}

	string trimmedInput = Text;
	trimmedInput.Trim();
	if (trimmedInput.empty()) return "";

	string safeSrcLang = SanitizeLangName(SrcLang);
	string safeDstLang = SanitizeLangName(DstLang);
	if (safeDstLang.empty()) return DebugReturn("Target language is missing.");

	string cacheKey = BuildCacheKey(endpoint, Text, safeSrcLang, safeDstLang);
	string cached = GetCachedTranslation(cacheKey);
	if (!cached.empty())
	{
		SrcLang = "UTF8";
		DstLang = "UTF8";
		return cached;
	}

	array<string> protectedParts;
	array<string> protectedTokens;
	bool protectionOverflow = false;
	string requestText = ProtectMarkup(Text, protectedParts, protectedTokens, protectionOverflow);
	if (protectionOverflow)
	{
		return DebugReturn("Subtitle contains too many markup fragments to protect safely.");
	}
	if (!HasTranslatableText(requestText, protectedTokens))
	{
		SrcLang = "UTF8";
		DstLang = "UTF8";
		return Text;
	}

	string langPrompt = (safeSrcLang.empty() ? "Translate the subtitle" : "Translate from " + safeSrcLang) + " to " + safeDstLang + ".";
	string raw = SendTranslationRequest(endpoint, SendHeader, BuildSystemPrompt(langPrompt, false), requestText);
	string ret = raw.empty() ? "" : CleanTranslatedText(raw, safeDstLang);

	if (NeedsQualityRetry(raw, ret, protectedTokens, Text, safeDstLang))
	{
		int maxRetries = GetEffectiveMaxQualityRetries();
		for (int i = 0; i < maxRetries; i++)
		{
			string retryRaw = SendTranslationRequest(endpoint, SendHeader, BuildSystemPrompt(langPrompt, true), requestText);
			string retryRet = retryRaw.empty() ? "" : CleanTranslatedText(retryRaw, safeDstLang);

			if (!retryRet.empty())
			{
				bool curInvalid = IsInvalidCleanedOutput(ret, protectedTokens, Text, safeDstLang);
				bool retryInvalid = IsInvalidCleanedOutput(retryRet, protectedTokens, Text, safeDstLang);
				if (!retryInvalid || curInvalid)
				{
					raw = retryRaw;
					ret = retryRet;
					if (!NeedsQualityRetry(raw, ret, protectedTokens, Text, safeDstLang)) break;
				}
			}
		}
	}

	if (!ret.empty() && IsInvalidCleanedOutput(ret, protectedTokens, Text, safeDstLang))
	{
		last_error = "Model output failed subtitle format validation.";
		ret = "";
	}

	if (ret.empty())
	{
		if (last_error.empty()) last_error = "Model returned an empty translation.";
		ret = DebugReturn(last_error);
	}
	else
	{
		ret = RestoreMarkup(ret, protectedParts, protectedTokens);
		SrcLang = "UTF8";
		DstLang = "UTF8";
		PutCachedTranslation(cacheKey, ret);
	}

	return ret;
}
