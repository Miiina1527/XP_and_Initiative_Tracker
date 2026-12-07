#ifndef AppVersion
  #error AppVersion must be supplied
#endif

[Setup]
AppId={{39D6EABC-D8BE-4F86-994C-F6DA3A83EBB5}
AppName=XP and Initiative Tracker
AppVersion={#AppVersion}
DefaultDirName={autopf}\XP and Initiative Tracker
DefaultGroupName=XP and Initiative Tracker
PrivilegesRequired=lowest
OutputDir=..\..\dist
OutputBaseFilename=xp-initiative-tracker-windows-x64
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Files]
Source: "..\..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\assets\fonts\OFL.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\XP and Initiative Tracker"; Filename: "{app}\xp_and_initiative_tracker.exe"
Name: "{autodesktop}\XP and Initiative Tracker"; Filename: "{app}\xp_and_initiative_tracker.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Run]
Filename: "{app}\xp_and_initiative_tracker.exe"; Description: "Launch XP and Initiative Tracker"; Flags: nowait postinstall skipifsilent
