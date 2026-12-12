; Micro-Manager 2.0 简体中文版安装脚本
; 由 build_cn_installer 流程使用，源目录为暂存树 stage\Release\x64

#define StageDir "C:\Users\PC\Desktop\2\stage\Release\x64"
#define OutDir "C:\Users\PC\Desktop\2\dist"
#define LangDir "C:\Users\PC\Desktop\2\tools\inno-lang"
#define MmVersion "2.0.3 CN"

[Setup]
AppId={{5D9C1E3A-7B21-4C8E-9F6A-1D2B3C4E5F60}
AppName=Micro-Manager 2.0 中文版
AppVersion={#MmVersion}
AppVerName=Micro-Manager 2.0 中文版 {#MmVersion}
AppPublisher=UCSF / 中文界面构建
AppPublisherURL=https://micro-manager.org
AppSupportURL=https://micro-manager.org
DefaultDirName={autopf}\Micro-Manager-2.0-CN
DefaultGroupName=Micro-Manager 2.0 中文版
DisableDirPage=no
DisableProgramGroupPage=no
OutputDir={#OutDir}
OutputBaseFilename=Micro-Manager-2.0.3-CN-Setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayIcon={app}\ImageJ.exe
UninstallDisplayName=Micro-Manager 2.0 中文版
VersionInfoVersion=2.0.3.0
VersionInfoCompany=UCSF
VersionInfoDescription=Micro-Manager 2.0 中文版 安装程序
VersionInfoProductName=Micro-Manager 2.0 中文版
ShowLanguageDialog=no

[Languages]
Name: "cn"; MessagesFile: "{#LangDir}\ChineseSimplified.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[InstallDelete]
Type: filesandordirs; Name: "{app}\plugins\Micro-Manager"
Type: filesandordirs; Name: "{app}\jre"
Type: files; Name: "{app}\CoreLogs\*"

[Files]
; 使用整棵暂存树，排除日志、旧卸载程序和用户级偏好文件
Source: "{#StageDir}\*"; DestDir: "{app}"; Excludes: "CoreLogs\*,unins000.*,IJ_Prefs.txt,ImageJ.cfg"; Flags: ignoreversion recursesubdirs createallsubdirs
; 配置文件仅在不存在时安装，避免覆盖用户设置
Source: "{#StageDir}\ImageJ.cfg"; DestDir: "{app}"; Flags: onlyifdoesntexist uninsneveruninstall

[Dirs]
Name: "{app}"; Permissions: users-modify
Name: "{app}\macros"; Permissions: users-modify
Name: "{app}\plugins"; Permissions: users-modify
Name: "{app}\mmplugins"; Permissions: users-modify
Name: "{app}\mmautofocus"; Permissions: users-modify
Name: "{app}\CoreLogs"; Permissions: users-modify

[Icons]
Name: "{group}\Micro-Manager 2.0 中文版"; Filename: "{app}\ImageJ.exe"; WorkingDir: "{app}"
Name: "{group}\卸载 Micro-Manager 2.0 中文版"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Micro-Manager 2.0 中文版"; Filename: "{app}\ImageJ.exe"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\ImageJ.exe"; WorkingDir: "{app}"; Description: "{cm:LaunchProgram,Micro-Manager 2.0 中文版}"; Flags: nowait postinstall skipifsilent
