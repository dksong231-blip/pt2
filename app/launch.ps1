$app = Join-Path $PSScriptRoot 'index.html'
$url = ([System.Uri]$app).AbsoluteUri
function Find-Browser {
  $names = @('msedge.exe','chrome.exe','whale.exe')
  foreach ($n in $names) {
    foreach ($root in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\App Paths','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths')) {
      $k = Join-Path $root $n
      if (Test-Path $k) { $p = (Get-ItemProperty $k).'(default)'; if ($p) { $p = $p.Trim('"'); if (Test-Path $p) { return $p } } }
    }
  }
  foreach ($p in @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe","$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe","$env:ProgramFiles\Google\Chrome\Application\chrome.exe","${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe","$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe","${env:ProgramFiles(x86)}\Naver\Naver Whale\Application\whale.exe","$env:ProgramFiles\Naver\Naver Whale\Application\whale.exe")) {
    if (Test-Path $p) { return $p }
  }
  return $null
}
$browser = Find-Browser
$args2 = "--app=`"$url`" --window-size=1300,900"
if ($browser) { Start-Process -FilePath $browser -ArgumentList $args2 } else { Start-Process $app }
