$root = 'D:\AppWebAvErickAlpusig'
$dir = Join-Path $root 'LabV5_Evidencia\capturas\operaciones'
$chrome = 'C:\Program Files\Google\Chrome\Application\chrome.exe'

$services = @(
  @{ Key = 'minimal';    Base = 'http://localhost:5118'; Title = 'MicroserviceSongV5 (Minimal API)' },
  @{ Key = 'controller'; Base = 'http://localhost:5274'; Title = 'MicroserviceSongControllerV5 (Controllers)' }
)

foreach ($svc in $services) {
  $key = $svc.Key
  $base = $svc.Base
  $title = $svc.Title

  $seedName = "CAP_evidencia_$key"
  $body = @{ songName = $seedName; songPath = '~/songFiles/captura.mp3'; plays = 1 } | ConvertTo-Json -Compress
  $seed = Invoke-RestMethod "$base/api/songs" -Method Post -ContentType 'application/json' -Body $body
  $id = $seed.idSong
  Write-Output "Registro base $key -> ID $id"

  foreach ($op in @('create', 'read', 'update', 'delete')) {
    $tpl = Get-Content -Raw (Join-Path $dir "_tmpl_$op.html")
    $tpl = $tpl.Replace('__TITLE__', $title).Replace('__BASE__', $base).Replace('__ID__', "$id")
    $tpl = $tpl.Replace('__CREATE_NAME__', "CAP_create_$key").Replace('__UPDATE_NAME__', "CAP_update_$key")

    $htmlPath = Join-Path $dir "$($op)_$($key).html"
    Set-Content -Path $htmlPath -Value $tpl -Encoding UTF8
    $pngPath = Join-Path $dir "$($op)_$($key).png"

    $profile = Join-Path $env:TEMP ('chrome-op-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
    $chromeArgs = @(
      '--headless=new', '--disable-gpu', '--no-sandbox', '--no-first-run',
      '--disable-web-security', '--allow-file-access-from-files',
      "--user-data-dir=$profile", '--window-size=1400,1000', '--virtual-time-budget=15000',
      "--screenshot=$pngPath", "file:///$($htmlPath -replace '\\','/')"
    )
    Start-Process -FilePath $chrome -ArgumentList $chromeArgs -Wait -NoNewWindow
    Write-Output ("  {0}_{1} -> {2}" -f $op, $key, (Test-Path $pngPath))
  }

  try { Invoke-WebRequest "$base/api/songs/$id" -Method Delete -ErrorAction Stop | Out-Null } catch { }
  $all = @(Invoke-RestMethod "$base/api/songs")
  foreach ($s in $all) {
    if ($null -ne $s -and $s.songName -like 'CAP_*') {
      try { Invoke-WebRequest "$base/api/songs/$($s.idSong)" -Method Delete -ErrorAction Stop | Out-Null } catch { }
    }
  }
}
