$usuarios = @("jperez","alopez","cdiaz")

foreach($u in $usuarios){
    Add-LocalGroupMember `
        -Group "Administradores" `
        -Member $u

    Write-Host "$u agregado al grupo de administradores"
}