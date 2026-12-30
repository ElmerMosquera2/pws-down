if (-not ([System.Management.Automation.PSTypeName]'System.Windows.Forms.SystemInformation').Type) {
    Add-Type -AssemblyName System.Windows.Forms -ErrorAction SilentlyContinue
}

$script:PwsBatteryApiReady = $null -ne ([System.Management.Automation.PSTypeName]'System.Windows.Forms.SystemInformation').Type
$script:PwsBatteryCacheResult = $null
$script:PwsBatteryCacheUntil = [DateTime]::MinValue
$script:PwsBatteryCacheTtlSeconds = 5

function Get-PwsBattery {
    $now = [DateTime]::UtcNow
    if ($now -lt $script:PwsBatteryCacheUntil) {
        return $script:PwsBatteryCacheResult
    }

    try {
        if (-not $script:PwsBatteryApiReady) {
            $script:PwsBatteryCacheResult = $null
            $script:PwsBatteryCacheUntil = $now.AddSeconds($script:PwsBatteryCacheTtlSeconds)
            return $null
        }

        $powerStatus = [System.Windows.Forms.SystemInformation]::PowerStatus
        $chargeStatus = $powerStatus.BatteryChargeStatus

        if (($chargeStatus -eq [System.Windows.Forms.BatteryChargeStatus]::Unknown) -or
            (($chargeStatus -band [System.Windows.Forms.BatteryChargeStatus]::NoSystemBattery) -ne 0) -or
            ($powerStatus.BatteryLifePercent -lt 0) -or
            ($powerStatus.BatteryLifePercent -gt 1)) {
            $script:PwsBatteryCacheResult = $null
            $script:PwsBatteryCacheUntil = $now.AddSeconds($script:PwsBatteryCacheTtlSeconds)
            return $null
        }

        $porcentaje = [int][math]::Round($powerStatus.BatteryLifePercent * 100)

        $style = "battery_full"
        if ($porcentaje -le 15) { $style = "battery_low" }
        elseif ($porcentaje -le 30) { $style = "battery_medium" }

        $isCharging = ($chargeStatus -band [System.Windows.Forms.BatteryChargeStatus]::Charging) -ne 0
        $isOnline = $powerStatus.PowerLineStatus -eq [System.Windows.Forms.PowerLineStatus]::Online

        $icono = if ($isOnline -and -not $isCharging -and $porcentaje -ge 99) {
            "✅🔋"      # Cargado
        } elseif ($isCharging -or $isOnline) {
            "⚡🔋"      # Cargando / Conectado
        } elseif ($porcentaje -le 10) {
            "🪫"        # Crítico
        } elseif ($porcentaje -le 15) {
            "⚠️🔋"      # Bajo
        } else {
            "🔋"        # Descargando
        }

        $script:PwsBatteryCacheResult = [PSCustomObject]@{ Value = "$icono $($porcentaje)%"; Style = $style }
        $script:PwsBatteryCacheUntil = $now.AddSeconds($script:PwsBatteryCacheTtlSeconds)
        return $script:PwsBatteryCacheResult
    } catch {
        $script:PwsBatteryCacheResult = $null
        $script:PwsBatteryCacheUntil = $now.AddSeconds($script:PwsBatteryCacheTtlSeconds)
        return $null
    }
}
