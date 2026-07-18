param(
	[string]$SourcePath = "",
	[string]$DestinationPath = "C:\Program Files\DAUM\PotPlayer\Extension\Subtitle\Translate\SubtitleTranslate - OpenRouter.as",
	[string]$LogPath = ""
)

$ErrorActionPreference = "Stop"

function Get-CanonicalPath {
	param(
		[string]$Path,
		[string]$BasePath
	)

	if ([System.IO.Path]::IsPathRooted($Path)) {
		return [System.IO.Path]::GetFullPath($Path)
	}

	return [System.IO.Path]::GetFullPath((Join-Path -Path $BasePath -ChildPath $Path))
}

function Write-InstallLog {
	param(
		[string]$Path,
		[string[]]$Lines
	)

	try {
		Set-Content -LiteralPath $Path -Value $Lines -Encoding UTF8
	}
	catch {
		Write-Warning "Could not write install log '$Path': $($_.Exception.Message)"
	}
}

if ([string]::IsNullOrWhiteSpace($SourcePath)) {
	$SourcePath = Join-Path -Path $PSScriptRoot -ChildPath "SubtitleTranslate - OpenRouter.as"
}

if ([string]::IsNullOrWhiteSpace($LogPath)) {
	$LogPath = Join-Path -Path $PSScriptRoot -ChildPath "install_openrouter_translator.log"
}

$temporaryPath = ""
$backupPath = ""
$destinationExisted = $false
$logPathValidated = $false

try {
	$SourcePath = Get-CanonicalPath -Path $SourcePath -BasePath $PSScriptRoot
	$DestinationPath = Get-CanonicalPath -Path $DestinationPath -BasePath $PSScriptRoot
	$LogPath = Get-CanonicalPath -Path $LogPath -BasePath $PSScriptRoot

	if (Test-Path -LiteralPath $DestinationPath -PathType Container) {
		throw "DestinationPath must be a file path, not a directory: $DestinationPath"
	}

	if ([System.IO.Path]::GetExtension($DestinationPath) -ine ".as") {
		throw "DestinationPath must end with .as: $DestinationPath"
	}

	$destinationDirectory = Split-Path -Path $DestinationPath -Parent
	if (-not (Test-Path -LiteralPath $destinationDirectory -PathType Container)) {
		throw "PotPlayer translation extension directory not found: $destinationDirectory"
	}

	if (Test-Path -LiteralPath $LogPath -PathType Container) {
		throw "LogPath must be a file path, not a directory: $LogPath"
	}

	$pathComparer = [System.StringComparer]::OrdinalIgnoreCase
	if ($pathComparer.Equals($SourcePath, $DestinationPath)) {
		throw "SourcePath and DestinationPath must be different files."
	}
	if ($pathComparer.Equals($SourcePath, $LogPath) -or $pathComparer.Equals($DestinationPath, $LogPath)) {
		throw "LogPath must not point to the source or destination file."
	}
	$logPathValidated = $true

	if (-not (Test-Path -LiteralPath $SourcePath -PathType Leaf)) {
		throw "Source file not found: $SourcePath"
	}

	$destinationExisted = Test-Path -LiteralPath $DestinationPath -PathType Leaf
	$temporaryName = ".{0}.tmp-codex-{1}" -f ([System.IO.Path]::GetFileName($DestinationPath)), ([guid]::NewGuid().ToString("N"))
	$temporaryPath = Join-Path -Path $destinationDirectory -ChildPath $temporaryName
	Copy-Item -LiteralPath $SourcePath -Destination $temporaryPath

	$sourceHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $SourcePath).Hash
	$temporaryHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $temporaryPath).Hash
	if ($sourceHash -ne $temporaryHash) {
		throw "Temporary copy verification failed."
	}

	if ($destinationExisted) {
		$timestamp = Get-Date -Format "yyyyMMdd-HHmmssfff"
		$backupSuffix = [guid]::NewGuid().ToString("N").Substring(0, 8)
		$backupPath = "$DestinationPath.bak-codex-$timestamp-$backupSuffix"
		Copy-Item -LiteralPath $DestinationPath -Destination $backupPath
	}

	try {
		Move-Item -LiteralPath $temporaryPath -Destination $DestinationPath -Force
		$temporaryPath = ""

		$installedHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $DestinationPath).Hash
		if ($sourceHash -ne $installedHash) {
			throw "Installed file verification failed."
		}
	}
	catch {
		$installError = $_.Exception.Message
		try {
			if ($destinationExisted -and (Test-Path -LiteralPath $backupPath -PathType Leaf)) {
				Copy-Item -LiteralPath $backupPath -Destination $DestinationPath -Force
			}
			elseif (-not $destinationExisted -and (Test-Path -LiteralPath $DestinationPath -PathType Leaf)) {
				Remove-Item -LiteralPath $DestinationPath -Force
			}
		}
		catch {
			throw "Install failed: $installError Rollback also failed: $($_.Exception.Message)"
		}

		throw "Install failed and the previous state was restored: $installError"
	}

	$installed = Get-Item -LiteralPath $DestinationPath
	$lines = @(
		"OK",
		"Installed=$($installed.FullName)",
		"InstalledLength=$($installed.Length)",
		"InstalledLastWriteTime=$($installed.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))"
	)

	if (-not [string]::IsNullOrWhiteSpace($backupPath)) {
		$backup = Get-Item -LiteralPath $backupPath
		$lines += @(
			"Backup=$($backup.FullName)",
			"BackupLength=$($backup.Length)",
			"BackupLastWriteTime=$($backup.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))"
		)
	}
	else {
		$lines += "Backup=none (new installation)"
	}

	Write-InstallLog -Path $LogPath -Lines $lines
	Write-Output ($lines -join [Environment]::NewLine)
	exit 0
}
catch {
	$errorMessage = $_.Exception.Message
	if (-not [string]::IsNullOrWhiteSpace($temporaryPath) -and (Test-Path -LiteralPath $temporaryPath -PathType Leaf)) {
		try {
			Remove-Item -LiteralPath $temporaryPath -Force
		}
		catch {
			Write-Warning "Could not remove temporary file '$temporaryPath': $($_.Exception.Message)"
		}
	}

	$lines = @(
		"ERROR",
		$errorMessage
	)

	if ($logPathValidated) {
		Write-InstallLog -Path $LogPath -Lines $lines
	}
	else {
		Write-Warning "Install log was not written because LogPath validation did not complete."
	}
	Write-Error $errorMessage
	exit 1
}
