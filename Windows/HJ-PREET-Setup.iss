; HJ Software Ecosystem — PREET Windows Installer (Inno Setup 6)
#define MyAppName "PREET"
#define MyAppPublisher "HJ"
#define MyAppVersion "2.0.0"
#define MyAppExeName "PreetWindowsAgent.exe"

[Setup]
AppId={{8F6D5C1A-4A21-4B8E-9C3B-1234567890HJ}
AppName={#MyAppPublisher} {#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\HJ\PREET
DefaultGroupName=HJ PREET
OutputBaseFilename=HJ-PREET-2.0.0-Windows-Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"
Name: "startup"; Description: "Start PREET automatically when Windows starts (Background + Lock-state status)"; GroupDescription: "Startup:"

[Files]
Source: "..\..\core-backend\*"; DestDir: "{app}\core-backend"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\..\shared\*"; DestDir: "{app}\shared"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\..\desktop-app\standalone\*"; DestDir: "{app}\desktop-app\standalone"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\..\device-agents\windows\PreetAgent\bin\Release\net8.0-windows\*"; DestDir: "{app}\agent"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\HJ PREET"; Filename: "powershell.exe"; Parameters: "-ExecutionPolicy Bypass -File ""{app}\start_preet_windows.ps1"""
Name: "{autodesktop}\HJ PREET"; Filename: "powershell.exe"; Parameters: "-ExecutionPolicy Bypass -File ""{app}\start_preet_windows.ps1"""; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "HJ_PREET_Agent"; ValueData: """{app}\agent\{#MyAppExeName}"""; Flags: uninsdeletevalue; Tasks: startup
