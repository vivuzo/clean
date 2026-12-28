# Thử trên máy GitHub: chữ ký gói cập nhật, cài vào Program Files, gỡ cài đặt.
$ErrorActionPreference = "Stop"
. "$PSScriptRoot\..\pc\lib\chu-ky.ps1"
function Can($dk, $ten) { if (-not $dk) { throw "KHONG DAT: $ten" }; Write-Host "Dat: $ten" }
$t = Join-Path $env:TEMP "thu-ky"; New-Item -ItemType Directory -Force $t | Out-Null
$c = New-SelfSignedCertificate -Subject "CN=Thu" -CertStoreLocation Cert:\CurrentUser\My -KeyExportPolicy Exportable -Provider "Microsoft Enhanced RSA and AES Cryptographic Provider"
Export-Certificate -Cert $c -FilePath "$t\thu.cer" | Out-Null
[IO.File]::WriteAllText("$t\goi.bin", "noi dung goi")
$k = [Security.Cryptography.X509Certificates.RSACertificateExtensions]::GetRSAPrivateKey($c)
$sig = [Convert]::ToBase64String($k.SignData([IO.File]::ReadAllBytes("$t\goi.bin"), [Security.Cryptography.HashAlgorithmName]::SHA256, [Security.Cryptography.RSASignaturePadding]::Pkcs1))
Can (Test-ChuKy "$t\goi.bin" $sig "$t\thu.cer") "goi dung chu ky duoc nhan"
Can (-not (Test-ChuKy "$t\goi.bin" $sig)) "goi do nguoi khac ky bi tu choi"
Can (-not (Test-ChuKy "$t\goi.bin" "")) "goi khong chu ky bi tu choi"
[IO.File]::AppendAllText("$t\goi.bin", "x")
Can (-not (Test-ChuKy "$t\goi.bin" $sig "$t\thu.cer")) "goi bi sua bi tu choi"

$mo = "$PSScriptRoot\..\pc\lib\mo.ps1"; $d = "$env:ProgramFiles\NheTenhPC"
powershell -NoProfile -ExecutionPolicy Bypass -File $mo -ChiCai
Can (Test-Path "$d\lib\nhetenh.cer") "da cai vao Program Files"
Can (@(Get-ChildItem ([Environment]::GetFolderPath("CommonDesktopDirectory")) -Filter "Vivuzo Clean PC.lnk").Count -eq 1) "co loi tat tren Desktop"
# Máy đã cài bản tên cũ, cập nhật trong ứng dụng: lần mở sau phải đổi lối tắt
$may = [Environment]::GetFolderPath("CommonDesktopDirectory")
Move-Item (Join-Path $may "Vivuzo Clean PC.lnk") (Join-Path $may "Nhe Tenh PC.lnk") -Force
powershell -NoProfile -ExecutionPolicy Bypass -File "$d\lib\mo.ps1" -ChiCai
Can (Test-Path (Join-Path $may "Vivuzo Clean PC.lnk")) "ban cap nhat tao loi tat ten moi"
Can (-not (Test-Path (Join-Path $may "Nhe Tenh PC.lnk"))) "ban cap nhat xoa loi tat ten cu"
Can ((Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\NheTenhPC").DisplayName -eq "Vivuzo Clean PC") "ten trong Settings la ten moi"
$acl = (Get-Acl "$d\NheTenhPC.ps1").Access | Where-Object { $_.IdentityReference -match "Users$" -and $_.FileSystemRights -match "Write|Modify|FullControl" }
Can (-not $acl) "nguoi dung thuong khong sua duoc ma"
powershell -NoProfile -ExecutionPolicy Bypass -File "$d\lib\mo.ps1" -GoBo
Start-Sleep 2
Can (-not (Test-Path $d)) "go cai dat sach"

# LM Studio: chỉ mất mô hình, còn nguyên cuộc trò chuyện. Chạy trên bản chép riêng để không lẫn kết quả với bước quét sau
$b = Join-Path $env:TEMP "thu-lm"; Copy-Item "$PSScriptRoot\..\pc" $b -Recurse
function Tep25MB([string]$f) { New-Item -ItemType Directory -Force (Split-Path $f) | Out-Null; $s = [IO.File]::Create($f); $s.SetLength(25MB); $s.Close() }
$nha = "$env:USERPROFILE\.lmstudio", "$env:USERPROFILE\.cache\lm-studio"
foreach ($n in $nha) { Tep25MB "$n\models\hang\mau\mau.gguf"; New-Item -ItemType Directory -Force "$n\conversations" | Out-Null; [IO.File]::WriteAllText("$n\conversations\1.json", "{}") }
Tep25MB "$env:USERPROFILE\.cache\thu-khac\a.bin"
powershell -NoProfile -ExecutionPolicy Bypass -File "$b\lib\quet.ps1" | Out-Null
$csv = (Get-ChildItem "$b\ketqua" -Recurse -Filter danh-sach-duyet.csv | Select-Object -First 1).FullName
$ds = @(Import-Csv $csv -Encoding UTF8)
$lm = @($ds | Where-Object { $_.MucTieu -like "*lmstudio*" -or $_.MucTieu -like "*lm-studio*" })
Can ($lm.Count -eq 2 -and -not ($lm | Where-Object { $_.MucTieu -notlike "*\models" -or $_.Duyet })) "LM Studio chi de xuat thu muc models, khong tick san"
Can (@($ds | Where-Object { $_.MucTieu -like "*\.cache\thu-khac" }).Count -eq 1) "bo dem khac van duoc liet ke"
foreach ($r in $ds) { $r.Duyet = if ($lm -contains $r) { "X" } else { "" } }
$ds | Export-Csv $csv -NoTypeInformation -Encoding UTF8
powershell -NoProfile -ExecutionPolicy Bypass -File "$b\lib\don.ps1" -File $csv | Out-Null
foreach ($n in $nha) {
  Can (-not (Test-Path "$n\models\hang")) "da xoa mo hinh trong $n"
  Can (Test-Path "$n\conversations\1.json") "con nguyen cuoc tro chuyen trong $n"
}
Can (Test-Path "$env:USERPROFILE\.cache\thu-khac\a.bin") "muc khong tick con nguyen"
Remove-Item $b, "$env:USERPROFILE\.lmstudio", "$env:USERPROFILE\.cache\lm-studio", "$env:USERPROFILE\.cache\thu-khac" -Recurse -Force
