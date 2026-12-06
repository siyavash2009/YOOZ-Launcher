; YOOZ Launcher - plain fallback installer (used only if yooz-setup.iss fails to compile).
; Version comes from the build: /DAppVersion=x.y.z
; Pictures you can replace (PNG, see installer/images/README.txt): installer/images/background.png
#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif

[Setup]
AppId={{A3D5C6E2-5B7F-4C1E-9F6A-2B8D4E7F1C90}
AppName=YOOZ Launcher
AppVersion={#AppVersion}
AppPublisher=YOOZ
DefaultDirName={localappdata}\Programs\YOOZ Launcher
DisableProgramGroupPage=yes
DisableWelcomePage=yes
DisableReadyPage=yes
DisableReadyMemo=yes
PrivilegesRequired=lowest
OutputDir=..\installer-out
OutputBaseFilename=YOOZ-Launcher-Setup-v{#AppVersion}
SetupIconFile=..\src\main\resources\yooz\yooz.ico
UninstallDisplayIcon={app}\YOOZ Launcher.exe
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
WizardImageFile=wizard-large.bmp
WizardSmallImageFile=wizard-small.bmp
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "..\out\YOOZ Launcher\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\YOOZ Launcher"; Filename: "{app}\YOOZ Launcher.exe"
Name: "{autodesktop}\YOOZ Launcher"; Filename: "{app}\YOOZ Launcher.exe"

[Run]
Filename: "{app}\YOOZ Launcher.exe"; Description: "{cm:LaunchProgram,YOOZ Launcher}"; Flags: nowait postinstall skipifsilent

