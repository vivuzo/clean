# Mở Vivuzo Clean PC. Lần đầu: chép vào Program Files rồi mở từ đó.
# Ứng dụng chạy bằng quyền Quản trị nên mã phải nằm ở nơi phần mềm thường không sửa được.
param([switch]$GoBo, [switch]$ChiCai)
$Nguon = Split-Path -Parent $PSScriptRoot
$Dich = Join-Path $env:ProgramFiles "NheTenhPC"
$Reg = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\NheTenhPC"
# Tên không dấu: máy Windows tiếng Anh không tạo được lối tắt có dấu
$Tat = @((Join-Path ([Environment]::GetFolderPath("CommonDesktopDirectory")) "Vivuzo Clean PC.lnk"), (Join-Path ([Environment]::GetFolderPath("CommonPrograms")) "Vivuzo Clean PC.lnk"))
# Lối tắt mang tên cũ: xóa khi cài và khi gỡ
$TatCu = @((Join-Path ([Environment]::GetFolderPath("CommonDesktopDirectory")) "Nhe Tenh PC.lnk"), (Join-Path ([Environment]::GetFolderPath("CommonPrograms")) "Nhe Tenh PC.lnk"))
$PS = Join-Path $env:SystemRoot "System32\WindowsPowerShell\v1.0\powershell.exe"

if ($GoBo) {
  if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process $PS -Verb RunAs -WindowStyle Hidden -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -GoBo"; exit 0
  }
  Remove-Item ($Tat + $TatCu) -Force -ErrorAction SilentlyContinue
  Remove-Item $Reg -Recurse -Force -ErrorAction SilentlyContinue
  Set-Location $env:SystemRoot
  Remove-Item $Dich -Recurse -Force -ErrorAction SilentlyContinue
  exit 0
}
function DatTen {
  $sh = New-Object -ComObject WScript.Shell
  foreach ($t in $Tat) { $l = $sh.CreateShortcut($t); $l.TargetPath = Join-Path $Dich "Nhe Tenh PC.bat"; $l.WorkingDirectory = $Dich; $l.IconLocation = Join-Path $Dich "icon.ico"; $l.WindowStyle = 7; $l.Save() }
  # Chỉ bỏ lối tắt tên cũ khi đã có đủ lối tắt mới, để máy không bị mất cả hai
  if (@($Tat | Where-Object { -not (Test-Path $_) }).Count -eq 0) { Remove-Item $TatCu -Force -ErrorAction SilentlyContinue }
  if (-not (Test-Path $Reg)) { New-Item $Reg -Force | Out-Null }
  @{ DisplayName = "Vivuzo Clean PC"; Publisher = "Đặng Ngọc Sơn"; DisplayIcon = "$Dich\icon.ico"; InstallLocation = $Dich; URLInfoAbout = "https://github.com/vivuzo/clean"; UninstallString = "`"$PS`" -NoProfile -ExecutionPolicy Bypass -File `"$Dich\lib\mo.ps1`" -GoBo" }.GetEnumerator() | ForEach-Object { Set-ItemProperty $Reg -Name $_.Key -Value $_.Value }
}
$ver = (Get-Content (Join-Path $Nguon "VERSION") -TotalCount 1).Trim()
if ($Nguon -ne $Dich) {
  $cu = if (Test-Path (Join-Path $Dich "VERSION")) { [version](Get-Content (Join-Path $Dich "VERSION") -TotalCount 1).Trim() } else { [version]"0.0" }
  if ([version]$ver -ge $cu) {
    New-Item -ItemType Directory -Force -Path (Join-Path $Dich "lib") | Out-Null
    foreach ($f in "NheTenhPC.ps1", "Nhe Tenh PC.bat", "VERSION", "GHI-CHU.txt", "icon.png", "icon.ico") { Copy-Item (Join-Path $Nguon $f) $Dich -Force }
    Copy-Item (Join-Path $Nguon "lib\*") (Join-Path $Dich "lib") -Force
    Get-ChildItem $Dich -Recurse -File | Unblock-File
  }
  DatTen
}
# Máy cập nhật ngay trong ứng dụng không qua bước cài: còn lối tắt tên cũ thì đổi sang tên mới ở lần mở sau
if ($Nguon -eq $Dich -and (@($TatCu | Where-Object { Test-Path $_ }).Count -gt 0)) { try { DatTen } catch { Write-Host $_.Exception.Message } }
$dang = (Get-Content (Join-Path $Dich "VERSION") -TotalCount 1).Trim()
Set-ItemProperty $Reg -Name DisplayVersion -Value $dang -ErrorAction SilentlyContinue
if ($ChiCai) { exit 0 }
Start-Process $PS -WindowStyle Hidden -ArgumentList "-NoProfile -STA -ExecutionPolicy Bypass -File `"$Dich\NheTenhPC.ps1`""
