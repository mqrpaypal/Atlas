@{
    Name        = 'Enable Game Mode'
    Description = 'Turns on Game Mode, which gives the game in the foreground priority and stops Windows Update installing drivers or showing restart notifications while you play. It is the Windows default; this puts it back if another tool turned it off.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        @{ Path = 'HKCU\Software\Microsoft\GameBar'; Name = 'AutoGameModeEnabled'; Type = 'DWord'; Data = 1 }
    )
}
