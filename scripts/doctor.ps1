#Requires -Version 5.1
<#
.SYNOPSIS
  Sorftime CLI environment self-check for Windows PowerShell 5.1+ (no bash required).

.DESCRIPTION
  Mirrors scripts/doctor.sh for Windows users whose default `bash` resolves to the
  WSL stub (WindowsApps\bash.exe -> REGDB_E_CLASSNOTREG). Checks node / npm /
  sorftime CLI / active profile, and with -Connect runs a live API call
  (CoinQuery, domain 1) verifying Code=0.

.PARAMETER Connect
  Also run a live API call and check the response exits 0 with "Code": 0.

.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts/doctor.ps1

.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts/doctor.ps1 -Connect

.NOTES
  Exit codes: 0 = all checks passed, 1 = at least one check failed.
#>
[CmdletBinding()]
param(
    [switch]$Connect
)

$ErrorActionPreference = "Continue"

# UTF-8 output so Chinese profile names / messages render correctly in any console.
try {
    $utf8 = New-Object System.Text.UTF8Encoding $false
    [Console]::OutputEncoding = $utf8
    $OutputEncoding = $utf8
} catch { }

$script:fail = 0
$script:arrow = [string][char]0x2192   # "->" arrow emitted by 'sorftime list' for the active profile

function Write-Ok($msg) {
    Write-Host "[OK]   $msg" -ForegroundColor Green
}

function Write-Fail($msg, $hint) {
    Write-Host "[FAIL] $msg" -ForegroundColor Red
    if ($hint) { Write-Host "       -> $hint" -ForegroundColor Yellow }
    $script:fail = 1
}

function Write-Warn($msg) {
    Write-Host "[WARN] $msg" -ForegroundColor Yellow
}

Write-Host "=== Sorftime CLI doctor (PowerShell) ===" -ForegroundColor Cyan

# 1. Node.js
$nodeVersion = $null
try { $nodeVersion = (& node --version 2>$null | Select-Object -First 1) } catch { }
if ($nodeVersion) {
    Write-Ok "node installed ($nodeVersion)"
} else {
    Write-Fail "node installed" "Install Node.js 16+: https://nodejs.org"
}

# 2. npm
$npmVersion = $null
try { $npmVersion = (& npm --version 2>$null | Select-Object -First 1) } catch { }
if ($npmVersion) {
    Write-Ok "npm installed ($npmVersion)"
} else {
    Write-Fail "npm installed" "npm ships with Node.js; reinstall Node.js if missing"
}

# 3. sorftime CLI
$sorftimeCmd = Get-Command sorftime -ErrorAction SilentlyContinue
if ($sorftimeCmd) {
    $sfVersion = $null
    try { $sfVersion = (& sorftime --version 2>$null | Select-Object -First 1) } catch { }
    if ($sfVersion) {
        Write-Ok "sorftime CLI installed (v$sfVersion)"
    } else {
        Write-Warn "sorftime CLI found but 'sorftime --version' returned nothing"
    }

    # 4. jq (optional)
    $jqCmd = Get-Command jq -ErrorAction SilentlyContinue
    if ($jqCmd) {
        Write-Ok "jq installed ($(& jq --version 2>$null))"
    } else {
        Write-Warn "jq not installed (optional; use ConvertFrom-Json or python instead)"
    }

    # 5. Profiles
    $profileList = ""
    try { $profileList = (& sorftime list 2>&1 | Out-String) } catch { }
    $hasProfile = ($profileList -match [regex]::Escape($script:arrow)) -or
                  ($profileList -match "Account-SK") -or
                  ($profileList -match "(?i)active")
    if ($hasProfile) {
        $active = ($profileList -split "`r?`n" | Where-Object { $_ -match [regex]::Escape($script:arrow) } | Select-Object -First 1)
        if (-not $active) { $active = "profile configured" }
        Write-Ok "profile configured: $($active.Trim())"
    } else {
        Write-Fail "at least one profile configured" `
            "Run: sorftime add <profile-name> <Account-SK>  (Account-SK from your Sorftime dashboard)"
    }

    # 6. Optional live connectivity test
    if ($Connect) {
        Write-Host "--- Live connectivity test (CoinQuery, domain=1) ---" -ForegroundColor Cyan
        $raw = $null
        try { $raw = (& sorftime api CoinQuery "{}" --domain 1 2>$null | Out-String) } catch { $raw = "" }
        $rc = $LASTEXITCODE
        if ($rc -eq 0 -and $raw -match '"Code"\s*:\s*0') {
            Write-Ok "live API call succeeded (Code=0)"
        } else {
            $snippet = ""
            if ($raw) { $snippet = $raw.Substring(0, [Math]::Min(160, $raw.Length)) }
            Write-Fail "live API call (rc=$rc)" `
                "Check network/proxy (Sorftime is direct-connect) and profile credits. Raw: $snippet"
        }
    }
} else {
    Write-Fail "sorftime CLI installed" `
        "Run: npm install -g sorftime-cli  (then: sorftime add <profile> <Account-SK>) - no account? 500 credits/7d at https://open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=skill_cli or open.sorftime.com (existing: DANNYVIP)"
}

Write-Host ""
if ($script:fail -eq 0) {
    Write-Host "All checks passed." -ForegroundColor Green
    exit 0
} else {
    Write-Host "Some checks failed - fix the items above, then re-run doctor.ps1" -ForegroundColor Red
    exit 1
}
