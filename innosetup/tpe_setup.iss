; Inno Setup Script for TPE - Simulateur d'Energies
; SEE THE DOCUMENTATION FOR DETAILS ON CREATING INNO SETUP SCRIPT FILES!

#define MyAppName "TPE - Simulateur d'Energies"
; The CI passes /DMyAppVersion=<tag version>; local builds fall back to 1.5.2
#ifndef MyAppVersion
  #define MyAppVersion "1.5.2"
#endif
#define MyAppPublisher "FromTheRags"
#define MyAppURL "https://github.com/FromTheRags/TPE"
#define MyAppExeName "tpe.exe"
#define SourceDir "..\dist\tpe-windows"
; Qt version bundled with the program, read from the deployed Qt6Core.dll.
#define QtCore SourceDir + "\Qt6Core.dll"
#if FileExists(QtCore)
  #define QtMajor 0
  #define QtMinor 0
  #define QtPatch 0
  #define QtBuild 0
  #expr GetVersionComponents(QtCore, QtMajor, QtMinor, QtPatch, QtBuild)
  #define QtVersion Str(QtMajor) + "." + Str(QtMinor) + "." + Str(QtPatch)
#else
  #error Qt6Core.dll not found in the package folder: build and deploy the program first.
#endif
; Name of the Start menu and desktop shortcuts: program version and Qt version.
#define ShortcutName MyAppName + " " + MyAppVersion + " (Qt " + QtVersion + ")"

[Setup]
AppId={{2860C2C5-C494-4C92-B9EB-25775443491B}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#ShortcutName}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
; Install for the current user only, without asking for administrator rights:
; {autopf} is then %LOCALAPPDATA%\Programs.
PrivilegesRequired=lowest
DefaultDirName={autopf}\TPE
DefaultGroupName=TPE Simulateur
UninstallDisplayIcon={app}\{#MyAppExeName}
OutputDir=..\dist
OutputBaseFilename=tpe-setup-v{#MyAppVersion}
SetupIconFile=..\assets\icone.ico
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "french"; MessagesFile: "compiler:Languages\French.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; The whole portable folder: program, images, examples, Qt libraries and every
; plugin folder windeployqt created.
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[InstallDelete]
; Shortcuts of a previous version: the old unversioned names and versioned
; names carrying another version number.
Type: files; Name: "{group}\{#MyAppName}*.lnk"
Type: files; Name: "{autodesktop}\{#MyAppName}*.lnk"

[Icons]
Name: "{group}\{#ShortcutName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#ShortcutName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent
