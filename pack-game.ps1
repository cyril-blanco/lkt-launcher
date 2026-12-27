# Checks a game folder and packs it for the LKT Launcher. See ADDING-GAMES.md.
param([Parameter(Mandatory)][string]$Folder, [Parameter(Mandatory)][ValidatePattern('^\d+(\.\d+)*$')][string]$Version)
$ErrorActionPreference = 'Stop'
$Folder = (Resolve-Path -LiteralPath $Folder).Path.TrimEnd('\')
$problems = New-Object Collections.Generic.List[string]; $hints = New-Object Collections.Generic.List[string]
$known = '.NET 10 Desktop Runtime (x64)', '.NET 9 Desktop Runtime (x64)', '.NET 8 Desktop Runtime (x64)', 'Visual C++ 2015-2022 (x64)', 'Visual C++ 2015-2022 (x86)', 'DirectX 9 (June 2010)'

$page = $null
$json = Join-Path $Folder 'lkt.json'
if (-not (Test-Path -LiteralPath $json)) { $problems.Add('There is no lkt.json in the folder.') }
else { try { $page = [IO.File]::ReadAllText($json) | ConvertFrom-Json } catch { $problems.Add("lkt.json cannot be read: $($_.Exception.Message)") } }

if ($page) {
    if (-not $page.name) { $problems.Add('lkt.json has no name.') }
    if (-not $page.summary) { $hints.Add('lkt.json has no summary.') } elseif ($page.summary.Length -gt 300) { $problems.Add('The summary is longer than 300 characters.') }
    if ($page.text -and $page.text.Length -gt 12000) { $problems.Add('The text is longer than 12,000 characters.') }
    $exe = $page.exe
    if (-not $exe) {
        $found = @(Get-ChildItem -LiteralPath $Folder -Filter *.exe -File)
        if ($found.Count -eq 1) { $exe = $found[0].Name } else { $problems.Add("lkt.json does not say which program starts the game, and the folder has $($found.Count) .exe files.") }
    }
    if ($exe) {
        if ($exe -match '^[\\/]|:|\.\.' -or $exe -notmatch '\.(exe|bat|cmd)$') { $problems.Add("exe has to be an .exe, .bat or .cmd inside the folder: $exe") }
        elseif (-not (Test-Path -LiteralPath (Join-Path $Folder $exe))) { $problems.Add("The program is missing: $exe") }
        elseif ($exe -match '\.(bat|cmd)$' -and (Select-String -LiteralPath (Join-Path $Folder $exe) -Pattern 'godot|unity|node |npm|python|dotnet run' -Quiet)) { $problems.Add("$exe starts a developer tool that friends do not have. Export the game as an .exe.") }
    }
    $pictures = @($page.screenshots) + @($page.cover) | Where-Object { $_ }
    if (@($page.screenshots | Where-Object { $_ }).Count -eq 0) { $hints.Add('There are no screenshots.') }
    if (@($page.screenshots).Count -gt 10) { $problems.Add('There are more than 10 screenshots.') }
    foreach ($picture in $pictures) {
        $path = Join-Path $Folder $picture
        if (-not (Test-Path -LiteralPath $path)) { $problems.Add("The picture is missing: $picture") }
        elseif ($picture -notmatch '\.jpe?g$') { $problems.Add("The picture has to be a .jpg: $picture") }
        elseif ((Get-Item -LiteralPath $path).Length -gt 4MB) { $problems.Add("The picture is larger than 4 MB: $picture") }
    }
    foreach ($need in @($page.needs | Where-Object { $_ })) { if (@($known | Where-Object { $_.IndexOf($need, [StringComparison]::OrdinalIgnoreCase) -ge 0 }).Count -ne 1) { $problems.Add("needs has to fit exactly one of the known names: $need") } }
}

$files = @(Get-ChildItem -LiteralPath $Folder -Recurse -File -Force)
foreach ($file in $files | Where-Object { $_.Name -match '^\.env|\.(pem|pfx|key|log)$|credential|secret|password' -or $_.FullName -match '\\\.git\\' } | Select-Object -First 10) { $hints.Add("Should this really go to everyone? $($file.FullName.Substring($Folder.Length + 1))") }

foreach ($hint in $hints) { Write-Host "Check:   $hint" }
if ($problems.Count) { foreach ($problem in $problems) { Write-Host "Problem: $problem" }; exit 1 }

$slug = ($page.name.ToLowerInvariant() -replace '[^a-z0-9]+', '-').Trim('-')
$zip = Join-Path (Split-Path $Folder) "$slug-v$Version.zip"
if (Test-Path -LiteralPath $zip) { Write-Host "Problem: $zip already exists. Use a higher version."; exit 1 }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::CreateFromDirectory($Folder, $zip)
$size = (Get-Item -LiteralPath $zip).Length
Write-Host ("Packed:  {0} ({1:N0} MB, {2} files)" -f $zip, ($size / 1MB), $files.Count)
if ($size -gt 2GB) { Write-Host 'Check:   GitHub does not take files over 2 GB. Make it smaller.' }
