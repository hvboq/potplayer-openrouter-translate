param(
	[string]$OutputDir = ""
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($OutputDir)) {
	$OutputDir = Join-Path -Path $PSScriptRoot -ChildPath "dist"
}
$OutputDir = [System.IO.Path]::GetFullPath($ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputDir))

$packageName = "potplayer-openrouter-translate"
$zipPath = Join-Path -Path $OutputDir -ChildPath "$packageName.zip"

$files = @(
	(Join-Path -Path $PSScriptRoot -ChildPath "SubtitleTranslate - OpenRouter.as"),
	(Join-Path -Path $PSScriptRoot -ChildPath "install_openrouter_translator.ps1"),
	(Join-Path -Path $PSScriptRoot -ChildPath "build_release.ps1"),
	(Join-Path -Path $PSScriptRoot -ChildPath "README.md"),
	(Join-Path -Path $PSScriptRoot -ChildPath "README.ko.md"),
	(Join-Path -Path $PSScriptRoot -ChildPath "LICENSE")
)

foreach ($file in $files) {
	if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
		throw "Required file not found: $file"
	}
}

New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
$temporaryZipPath = Join-Path -Path $OutputDir -ChildPath (".{0}.tmp-{1}.zip" -f $packageName, ([guid]::NewGuid().ToString("N")))

try {
	Compress-Archive -LiteralPath $files -DestinationPath $temporaryZipPath

	Add-Type -AssemblyName System.IO.Compression.FileSystem
	$archive = [System.IO.Compression.ZipFile]::OpenRead($temporaryZipPath)
	try {
		$actualEntries = @($archive.Entries | ForEach-Object { $_.FullName } | Sort-Object)
		$expectedEntries = @($files | ForEach-Object { [System.IO.Path]::GetFileName($_) } | Sort-Object)
		if (($actualEntries -join "`n") -ne ($expectedEntries -join "`n")) {
			throw "Release archive verification failed: unexpected file list."
		}
	}
	finally {
		$archive.Dispose()
	}

	if (Test-Path -LiteralPath $zipPath -PathType Leaf) {
		$replacementBackupPath = Join-Path -Path $OutputDir -ChildPath (".{0}.previous-{1}.zip" -f $packageName, ([guid]::NewGuid().ToString("N")))
		[System.IO.File]::Replace($temporaryZipPath, $zipPath, $replacementBackupPath)
		$temporaryZipPath = ""
		try {
			Remove-Item -LiteralPath $replacementBackupPath -Force
		}
		catch {
			Write-Warning "Release was built, but the temporary previous archive could not be removed: $replacementBackupPath"
		}
	}
	else {
		[System.IO.File]::Move($temporaryZipPath, $zipPath)
		$temporaryZipPath = ""
	}
}
finally {
	if (-not [string]::IsNullOrWhiteSpace($temporaryZipPath) -and (Test-Path -LiteralPath $temporaryZipPath -PathType Leaf)) {
		Remove-Item -LiteralPath $temporaryZipPath -Force
	}
}

Get-Item -LiteralPath $zipPath | Select-Object FullName, Length, LastWriteTime
