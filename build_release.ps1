param(
	[string]$OutputDir = ""
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($OutputDir)) {
	$OutputDir = Join-Path -Path $PSScriptRoot -ChildPath "dist"
}
$provider = $null
$drive = $null
$resolvedOutputDir = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputDir.Trim(), [ref]$provider, [ref]$drive)
if ($null -eq $provider -or $provider.Name -ne "FileSystem") {
	throw "OutputDir must use a FileSystem path: $OutputDir"
}
$OutputDir = [System.IO.Path]::GetFullPath($resolvedOutputDir)

$packageName = "potplayer-openrouter-translate"
$zipPath = Join-Path -Path $OutputDir -ChildPath "$packageName.zip"

if (Test-Path -LiteralPath $OutputDir -PathType Leaf) {
	throw "OutputDir must be a directory path, not a file: $OutputDir"
}

if (Test-Path -LiteralPath $zipPath -PathType Container) {
	throw "Release zip destination must be a file path, not a directory: $zipPath"
}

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

[System.IO.Directory]::CreateDirectory($OutputDir) | Out-Null
$temporaryZipPath = Join-Path -Path $OutputDir -ChildPath (".{0}.tmp-{1}.zip" -f $packageName, ([guid]::NewGuid().ToString("N")))

try {
	Add-Type -AssemblyName System.IO.Compression
	Add-Type -AssemblyName System.IO.Compression.FileSystem
	$createArchive = [System.IO.Compression.ZipFile]::Open($temporaryZipPath, [System.IO.Compression.ZipArchiveMode]::Create)
	try {
		foreach ($file in $files) {
			[System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
				$createArchive,
				$file,
				[System.IO.Path]::GetFileName($file),
				[System.IO.Compression.CompressionLevel]::Optimal
			) | Out-Null
		}
	}
	finally {
		$createArchive.Dispose()
	}

	$archive = [System.IO.Compression.ZipFile]::OpenRead($temporaryZipPath)
	try {
		$actualEntries = @($archive.Entries | ForEach-Object { $_.FullName } | Sort-Object)
		$expectedEntries = @($files | ForEach-Object { [System.IO.Path]::GetFileName($_) } | Sort-Object)
		if (($actualEntries -join "`n") -cne ($expectedEntries -join "`n")) {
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
