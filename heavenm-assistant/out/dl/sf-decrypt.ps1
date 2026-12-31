$k = 'LMWhatTheDucking2021'
function sf([string]$c) {
  $b = [Convert]::FromBase64String($c)
  $sb = [Text.StringBuilder]::new()
  for ($i = 0; $i -lt $b.Length; $i++) {
    [void]$sb.Append([char]($b[$i] -bxor [int][char]$k[$i % $k.Length]))
  }
  $sb.ToString()
}
$targets = [ordered]@{
  'baseUrl(p4)'   = 'JDkjGFtbexwRKQEERQAJBEJDHFIjIA=='
  'aesKey(p7)'    = 'fiw2DAcSMlxWdhQAD1xbUQ=='
  'aesIv(p8)'     = 'Ki4xCQIXNgkBJhYCDw0PAQ=='
  'jsonfield'     = 'Pzk2HBQH'
  'cond10str'     = 'Kiw+BAQQ'
  'cond11str'     = 'Pzg0CwQHJw=='
  'cond13msg'     = 'ISgkGwATMQ=='
  'trialmsg'      = 'q/vlj9TVs/3Voc3bhNXv'
  'rootdlgtitle'  = 'pOX6jePtsvTPFjosPw=='
}
foreach ($name in $targets.Keys) {
  Write-Host ("{0,-14} : {1}" -f $name, (sf $targets[$name]))
}