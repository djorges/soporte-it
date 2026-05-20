$limite = (Get-Date).AddDays(-90)
$usuarios = Get-LocalUser

foreach ($u in $usuarios) {
    $ultimoLogon = $u.LastLogon

    #validar pertenencia a grupo
    $grupos = Get-LocalGroup | ForEach-Object {
        $grupo = $_.Name
        try {
            Get-LocalGroupMember $grupo -ErrorAction Stop |
            Where-Object { $_.Name -match $u.Name } |
            Select-Object @{Name="Grupo";Expression={$grupo}}

        } catch {}
    }

    
    if (($ultimoLogon -lt $limite) -and ($grupos.Count -eq 0)) {

        Write-Host "Eliminando usuario:" $u.Name

        Remove-LocalUser -Name $u.Name
    }
}