$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$RepoUrl = "https://github.com/DannyIRUMVA/bytecode-command-line-interface.git"
$InstallDir = if ($env:BYTECODE_INSTALL_DIR) { $env:BYTECODE_INSTALL_DIR } else { Join-Path $HOME ".bytecode-cli" }
$InstallLog = if ($env:BYTECODE_INSTALL_LOG) { $env:BYTECODE_INSTALL_LOG } else { Join-Path ([IO.Path]::GetTempPath()) "bytecode-install.log" }
Set-Content -Path $InstallLog -Value ""

function Invoke-Quiet($Label, [ScriptBlock]$Command) {
	Write-Host $Label
	try {
		& $Command *> $InstallLog
	} catch {
		Write-Error "${Label} failed. Log: $InstallLog"
		if (Test-Path -LiteralPath $InstallLog) { Get-Content -Tail 40 $InstallLog | Write-Error }
		throw
	}
	if ($LASTEXITCODE -ne 0) {
		Write-Error "${Label} failed. Log: $InstallLog"
		if (Test-Path -LiteralPath $InstallLog) { Get-Content -Tail 40 $InstallLog | Write-Error }
		exit $LASTEXITCODE
	}
}

function Require-Command($Name) {
	if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
		throw "'$Name' irakenewe ariko ntiyabonetse. Banza winjize Git, Node.js, na npm, hanyuma wongere ukoreshe iyi script."
	}
}

Require-Command git
Require-Command node
Require-Command npm

if (Test-Path -LiteralPath (Join-Path $InstallDir ".git")) {
	Invoke-Quiet "Kuvugurura ByteCode..." { git -C $InstallDir pull --ff-only --quiet }
} elseif (Test-Path -LiteralPath $InstallDir) {
	throw "$InstallDir exists but is not a git repository. Set BYTECODE_INSTALL_DIR to another path or remove that folder."
} else {
	Invoke-Quiet "Kwinjiza ByteCode..." { git clone --quiet $RepoUrl $InstallDir }
}

Set-Location $InstallDir
Invoke-Quiet "Gutegura amapakeji..." { npm install --ignore-scripts --silent --no-fund --no-audit --loglevel=error }
Invoke-Quiet "Kubaka ByteCode..." { npm run build --silent }
Push-Location "packages/coding-agent"
Invoke-Quiet "Gushyira ByteCode muri terminal..." { npm link --silent }
Pop-Location

$ByteCodeAgentDir = if ($env:BYTECODE_AGENT_DIR) { $env:BYTECODE_AGENT_DIR } else { Join-Path $HOME ".bytecode/agent" }
New-Item -ItemType Directory -Force -Path (Join-Path $ByteCodeAgentDir "skills") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $ByteCodeAgentDir "data") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $ByteCodeAgentDir "scripts") | Out-Null
Copy-Item -Recurse -Force (Join-Path $InstallDir "resources/bytecode/agent/skills/bytecode-community") (Join-Path $ByteCodeAgentDir "skills")
Copy-Item -Force (Join-Path $InstallDir "resources/bytecode/agent/data/*") (Join-Path $ByteCodeAgentDir "data")
Copy-Item -Force (Join-Path $InstallDir "resources/bytecode/agent/scripts/*") (Join-Path $ByteCodeAgentDir "scripts")

if ($env:BYTECODE_INSTALL_MBAZA_NLP -eq "1" -or $env:BYTECODE_INSTALL_MBAZA_NLP -eq "true") {
	$MbazaDataset = if ($env:BYTECODE_MBAZA_NLP_DATASET) { $env:BYTECODE_MBAZA_NLP_DATASET } else { "mbazaNLP/kinyarwanda_monolingual_v01.0" }
	$MbazaArgs = @((Join-Path $ByteCodeAgentDir "scripts/import-mbaza-nlp.mjs"), "--dataset", $MbazaDataset)
	if ($env:BYTECODE_MBAZA_METADATA_ONLY -eq "1" -or $env:BYTECODE_MBAZA_METADATA_ONLY -eq "true") {
		$MbazaArgs += "--metadata-only"
	}
	node @MbazaArgs
}

if ($env:AZURE_OPENAI_API_KEY -and ($env:AZURE_OPENAI_BASE_URL -or $env:AZURE_OPENAI_RESOURCE_NAME)) {
	$AuthPath = Join-Path $ByteCodeAgentDir "auth.json"
	$Auth = if (Test-Path -LiteralPath $AuthPath) { Get-Content -Raw $AuthPath | ConvertFrom-Json -AsHashtable } else { @{} }
	$ResourceName = $env:AZURE_OPENAI_RESOURCE_NAME
	if (-not $ResourceName -and $env:AZURE_OPENAI_BASE_URL) {
		try { $ResourceName = ([Uri]$env:AZURE_OPENAI_BASE_URL).Host.Split('.')[0] } catch { $ResourceName = $null }
	}
	$BaseUrl = if ($env:AZURE_OPENAI_BASE_URL) { $env:AZURE_OPENAI_BASE_URL } elseif ($ResourceName) { "https://$ResourceName.openai.azure.com" } else { $null }
	$AzureEnv = @{}
	if ($BaseUrl) { $AzureEnv["AZURE_OPENAI_BASE_URL"] = $BaseUrl }
	if ($ResourceName) { $AzureEnv["AZURE_OPENAI_RESOURCE_NAME"] = $ResourceName }
	if ($env:AZURE_OPENAI_API_VERSION) { $AzureEnv["AZURE_OPENAI_API_VERSION"] = $env:AZURE_OPENAI_API_VERSION }
	$Auth["azure-openai-responses"] = @{
		type = "api_key"
		key = "AZURE_OPENAI_API_KEY"
		env = $AzureEnv
	}
	$Auth | ConvertTo-Json -Depth 8 | Set-Content -Encoding utf8 -Path $AuthPath
}

Write-Host ""
Write-Host "ByteCode CLI installed successfully."
Write-Host "Kinyarwanda keyword data installed in: $ByteCodeAgentDir"
Write-Host "Run: bytecode --help"
