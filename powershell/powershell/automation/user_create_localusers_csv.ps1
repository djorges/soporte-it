$usuarios = Import-Csv "usuarios.csv"

foreach($u in $usuarios){
    $defaultPassword = ConvertTo-SecureString "Temp123*" `
      -AsPlainText -Force

   New-LocalUser `
      -Name $u.Usuario `
      -FullName $u.Nombre `
      -Description $u.Departamento `
      -Password $defaultPassword

   Write-Host "Usuario creado:" $u.Usuario
}