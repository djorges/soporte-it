Get-LocalUser |
SelectObject Name, Enabled, LastLogon |
Export-Csv "usuarios.csv" -NoTypeInformation