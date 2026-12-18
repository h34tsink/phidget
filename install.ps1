# Phidget — Desk Buddy one-line installer for Windows x64.
# Usage:
#   irm https://raw.githubusercontent.com/h34tsink/phidget/main/install.ps1 | iex
# Optional environment variables:
#   PHIDGET_VERSION=1.0.0          Install a specific release tag (default: latest)
#   PHIDGET_MODE=portable          Use portable ZIP instead of Setup EXE (default: installer)
#   PHIDGET_INSTALL_DIR=<path>     Override install destination
#   PHIDGET_NO_LAUNCH=1            Do not launch Phidget after installing
#   PHIDGET_NO_SHORTCUT=1          Skip Start Menu shortcut creation in portable mode
#   PHIDGET_LOCAL_DIR=<path>       Install from a local dist folder containing SHA256SUMS.txt

& {
    $ErrorActionPreference = 'Stop'

    if ( $env:OS -ne 'Windows_NT' -or -not [Environment]::Is64BitOperatingSystem ) {
        throw 'Phidget currently supports 64-bit Windows 10 or Windows 11.'
    }

    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    } catch {}

    $repo        = 'h34tsink/phidget'
    $mode        = if ( $env:PHIDGET_MODE ) { $env:PHIDGET_MODE.Trim().ToLowerInvariant() } else { 'installer' }
    $version     = if ( $env:PHIDGET_VERSION ) { $env:PHIDGET_VERSION.Trim().TrimStart( 'v' ) } else { '' }
    $localDir    = if ( $env:PHIDGET_LOCAL_DIR ) { $env:PHIDGET_LOCAL_DIR.Trim() } else { '' }
    $installDir  = if ( $env:PHIDGET_INSTALL_DIR ) { $env:PHIDGET_INSTALL_DIR.Trim() } else { Join-Path $env:LOCALAPPDATA 'Programs\Phidget' }
    $noLaunch    = $env:PHIDGET_NO_LAUNCH -eq '1'
    $noShortcut  = $env:PHIDGET_NO_SHORTCUT -eq '1'

    if ( $mode -notin @( 'installer', 'portable' ) ) {
        throw "Unsupported PHIDGET_MODE '$mode'. Expected 'installer' or 'portable'."
    }

    # Check for .NET 8 Desktop Runtime
    $hasNet8Desktop = $false
    $dotnetCmd = Get-Command dotnet -ErrorAction SilentlyContinue
    if ( $dotnetCmd ) {
        try {
            $runtimes = & $dotnetCmd.Source --list-runtimes 2>$null
            if ( $runtimes -match 'Microsoft\.WindowsDesktop\.App\s+8\.' ) { $hasNet8Desktop = $true }
        } catch {}
    }
    if ( -not $hasNet8Desktop ) {
        Write-Warning '.NET 8 Desktop Runtime (x64) was not detected. Phidget needs it to run: https://dotnet.microsoft.com/en-us/download/dotnet/8.0'
    }

    $tmpDir = Join-Path ( [IO.Path]::GetTempPath() ) ( 'phidget-install-' + [Guid]::NewGuid().ToString( 'N' ).Substring( 0, 8 ) )
    New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null

    try {
        $artifactPath = ''
        $artifactName = ''
        $sumsPath     = ''

        if ( $localDir ) {
            if ( -not ( Test-Path $localDir ) ) { throw "PHIDGET_LOCAL_DIR not found: $localDir" }
            $pattern = if ( $mode -eq 'portable' ) {
                if ( $version ) { "Phidget-v$version-win64.zip" } else { 'Phidget-*-win64.zip' }
            } else {
                if ( $version ) { "Phidget-Setup-v$version.exe" } else { 'Phidget-Setup-*.exe' }
            }
            $match = Get-ChildItem -Path $localDir -Filter $pattern -File | Sort-Object LastWriteTime -Descending | Select-Object -First 1
            if ( -not $match ) { throw "Could not find $pattern under $localDir" }

            $artifactName = $match.Name
            $artifactPath = Join-Path $tmpDir $artifactName
            Copy-Item $match.FullName $artifactPath -Force

            $localSums = Join-Path $localDir 'SHA256SUMS.txt'
            if ( Test-Path $localSums ) {
                $sumsPath = Join-Path $tmpDir 'SHA256SUMS.txt'
                Copy-Item $localSums $sumsPath -Force
            }
        }
        else {
            $apiUrl = if ( $version ) {
                "https://api.github.com/repos/$repo/releases/tags/v$version"
            } else {
                "https://api.github.com/repos/$repo/releases/latest"
            }
            Write-Host "==> Checking GitHub release metadata ($apiUrl)..." -ForegroundColor Cyan
            $headers = @{ 'User-Agent' = 'Phidget-Installer'; 'Accept' = 'application/vnd.github+json' }
            $rel = Invoke-RestMethod -Uri $apiUrl -Headers $headers -UseBasicParsing

            $assetRegex = if ( $mode -eq 'portable' ) { '^Phidget-.*-win64\.zip$' } else { '^Phidget-Setup-.*\.exe$' }
            $asset = $rel.assets | Where-Object { $_.name -match $assetRegex } | Select-Object -First 1
            if ( -not $asset ) { throw "No matching $mode release asset found in $($rel.tag_name)." }

            $artifactName = $asset.name
            $artifactPath = Join-Path $tmpDir $artifactName
            Write-Host "==> Downloading $artifactName..." -ForegroundColor Cyan
            Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $artifactPath -Headers @{ 'User-Agent' = 'Phidget-Installer' } -UseBasicParsing

            $sumsAsset = $rel.assets | Where-Object { $_.name -eq 'SHA256SUMS.txt' } | Select-Object -First 1
            if ( $sumsAsset ) {
                $sumsPath = Join-Path $tmpDir 'SHA256SUMS.txt'
                Invoke-WebRequest -Uri $sumsAsset.browser_download_url -OutFile $sumsPath -Headers @{ 'User-Agent' = 'Phidget-Installer' } -UseBasicParsing
            }
        }

        # Verify SHA-256 checksum when SHA256SUMS.txt is available
        if ( $sumsPath -and ( Test-Path $sumsPath ) ) {
            $escapedName = [Regex]::Escape( $artifactName )
            $line = Get-Content $sumsPath | Where-Object { $_ -match "^\s*([0-9a-fA-F]{64})\s+$escapedName(\s|$)" } | Select-Object -First 1
            if ( $line ) {
                $expected = ( [Regex]::Match( $line, '^\s*([0-9a-fA-F]{64})' ).Groups[ 1 ].Value ).ToLowerInvariant()
                $actual   = ( Get-FileHash -Path $artifactPath -Algorithm SHA256 ).Hash.ToLowerInvariant()
                if ( $actual -ne $expected ) {
                    throw "SHA-256 verification failed for $artifactName! Expected $expected, got $actual."
                }
                Write-Host "==> SHA-256 verified ($actual)" -ForegroundColor Green
            }
        }

        # Stop any running Phidget / Desk Buddy instance cleanly before upgrading
        $running = @( Get-CimInstance Win32_Process -Filter "Name LIKE 'Godot%.exe' OR Name = 'Phidget.exe'" -ErrorAction SilentlyContinue | Where-Object {
            $_.Name -eq 'Phidget.exe' -or ( $_.CommandLine -and ( $_.CommandLine -match 'deskbuddy|Phidget' ) -and $_.CommandLine -notmatch '(^|\s)(-e|--editor)(\s|$)' )
        } )
        foreach ( $wmi in $running ) {
            $proc = Get-Process -Id $wmi.ProcessId -ErrorAction SilentlyContinue
            if ( $proc -and -not $proc.HasExited ) {
                try { $null = $proc.CloseMainWindow() } catch {}
                if ( -not $proc.WaitForExit( 2000 ) ) {
                    Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
                    $null = $proc.WaitForExit( 4000 )
                }
            }
        }

        if ( $mode -eq 'installer' ) {
            $argList = @( '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/CLOSEAPPLICATIONS', '/TASKS="desktopicon"' )
            if ( $env:PHIDGET_INSTALL_DIR ) { $argList += "/DIR=`"$installDir`"" }
            Write-Host "==> Installing Phidget via $artifactName..." -ForegroundColor Cyan
            $setupProc = Start-Process -FilePath $artifactPath -ArgumentList $argList -Wait -PassThru
            if ( $setupProc.ExitCode -ne 0 ) {
                throw "Installer exited with code $($setupProc.ExitCode)."
            }
        }
        else {
            Write-Host "==> Extracting portable Phidget into $installDir..." -ForegroundColor Cyan
            if ( -not ( Test-Path $installDir ) ) {
                New-Item -ItemType Directory -Force -Path $installDir | Out-Null
            }
            Expand-Archive -Path $artifactPath -DestinationPath $installDir -Force

            if ( -not $noShortcut ) {
                $programsDir = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'
                $desktopDir  = [Environment]::GetFolderPath( 'Desktop' )
                $exeTarget   = Join-Path $installDir 'Phidget.exe'
                $wsh = $null
                try {
                    $wsh = New-Object -ComObject WScript.Shell
                    foreach ( $dir in @( $programsDir, $desktopDir ) ) {
                        if ( [string]::IsNullOrWhiteSpace( $dir ) -or -not ( Test-Path $dir ) ) { continue }
                        $sc = $wsh.CreateShortcut( ( Join-Path $dir 'Phidget.lnk' ) )
                        $sc.TargetPath       = $exeTarget
                        $sc.WorkingDirectory = $installDir
                        $sc.IconLocation     = "$exeTarget,0"
                        $sc.Description      = 'Phidget — Desk Buddy'
                        $sc.Save()
                    }
                }
                finally {
                    if ( $wsh ) { [void][Runtime.InteropServices.Marshal]::ReleaseComObject( $wsh ) }
                }
            }
        }

        $installedExe = Join-Path $installDir 'Phidget.exe'
        Write-Host "==> Phidget installed at $installedExe" -ForegroundColor Green

        if ( -not $noLaunch -and ( Test-Path $installedExe ) ) {
            Write-Host '==> Launching Phidget...' -ForegroundColor Cyan
            Start-Process -FilePath $installedExe | Out-Null
        }
    }
    finally {
        if ( Test-Path $tmpDir ) {
            Remove-Item $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
