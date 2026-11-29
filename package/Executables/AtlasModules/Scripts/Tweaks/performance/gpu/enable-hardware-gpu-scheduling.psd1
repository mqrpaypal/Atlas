@{
    Name        = 'Enable Hardware-Accelerated GPU Scheduling'
    Description = 'Turns on hardware-accelerated GPU scheduling (HAGS), so the graphics card manages its own video memory and work queue. NVIDIA GeForce RTX 40 cards need it for DLSS Frame Generation. Windows only uses it when the graphics driver supports it, and it takes effect after a restart.'
    Registry    = @(
        # 2 = on, 1 = off. The Settings switch under System > Display > Graphics writes the same value.
        # https://learn.microsoft.com/windows-hardware/drivers/display/hardware-accelerated-gpu-scheduling
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers'; Name = 'HwSchMode'; Type = 'DWord'; Data = 2 }
    )
}
