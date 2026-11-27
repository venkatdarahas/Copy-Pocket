# Run in Windows PowerShell (STA). Slots stay in memory, never written to disk.
param([string]$Port)
Add-Type -AssemblyName System.Windows.Forms
if (!$Port) {
 Write-Host 'Available ports:' ([System.IO.Ports.SerialPort]::GetPortNames() -join ', ')
 $Port = Read-Host 'Enter the Pico COM port, for example COM5'
}
$serial = New-Object System.IO.Ports.SerialPort $Port,115200,None,8,One
$serial.NewLine = "`n"
$serial.DtrEnable = $true
$serial.ReadTimeout = 100
$serial.WriteTimeout = 500
$slots = @($null,$null,$null,$null)
function Send([string]$s) { $serial.WriteLine($s) }
function Preview([int]$i) {
 $p = 'Empty'
 if ($null -ne $slots[$i]) {
  $p = $slots[$i] -replace '[\r\n\t]', ' '
  $p = $p -replace '[^\x20-\x7E]', '?'
  if ($p.Length -gt 63) {$p=$p.Substring(0,63)}
 }
 Send "PREVIEW $($i+1) $p"
}
try {
 $serial.Open()
 Write-Host 'Copy Pocket running. Keep this window open. Ctrl+C exits.'
 Write-Host 'Hold a slot to save; tap to recall. Focus your target app before Paste.'
 $buffer='';$lastBeat=[datetime]::MinValue
 while ($true) {
  if (([datetime]::Now-$lastBeat).TotalSeconds -ge 1) {Send 'READY';$lastBeat=[datetime]::Now}
  $buffer += $serial.ReadExisting()
  while ($buffer.Contains("`n")) {
   $pos=$buffer.IndexOf("`n");$msg=$buffer.Substring(0,$pos).Trim();$buffer=$buffer.Substring($pos+1)
   Write-Host "Pico says: [$msg]"
   if ($msg -eq 'HELLO COPYPOCKET1') {Send 'READY';for($j=0;$j -lt 4;$j++){Preview $j};continue}
   if ($msg -notmatch '^(SAVE|LOAD|PASTE) ([1-4])$') {continue}
   $cmd=$Matches[1];$i=[int]$Matches[2]-1
   Write-Host "Recieved: $msg"
   try {
    if ($cmd -eq 'SAVE') {
     if (![System.Windows.Forms.Clipboard]::ContainsText()) {Send 'STATUS No plain text copied';continue}
     $text=[System.Windows.Forms.Clipboard]::GetText()
     if ($text.Length -gt 100000) {Send 'STATUS Text exceeds 100k limit';continue}
     $slots[$i]=$text;Preview $i;Send "STATUS Saved slot $($i+1)"
    } else {
     if ($null -eq $slots[$i] -or $slots[$i].Length -eq 0) {Send 'STATUS Slot is empty';continue}
     [System.Windows.Forms.Clipboard]::SetText($slots[$i])
     if ($cmd -eq 'PASTE') {
      [System.Windows.Forms.SendKeys]::SendWait('^v')
      Send 'STATUS Paste shortcut sent'
     } else {Send "STATUS Recalled slot $($i+1)"}
    }
   } catch {Send 'STATUS Clipboard busy - try again'}
  }
  if($buffer.Length -gt 1024){$buffer=''}
  Start-Sleep -Milliseconds 15
 }
} finally {if($serial.IsOpen){$serial.Close()};$serial.Dispose()}
