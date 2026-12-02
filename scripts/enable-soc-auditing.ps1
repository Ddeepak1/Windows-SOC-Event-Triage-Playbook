auditpol /set /subcategory:"Logon" /success:enable /failure:enable
auditpol /set /category:"Logon/Logoff" /success:enable /failure:enable
auditpol /set /subcategory:"Process Creation" /success:enable
auditpol /set /subcategory:"User Account Management" /success:enable
Write-Host "[+] SOC audit subcategories enabled." -ForegroundColor Green
