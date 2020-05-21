@echo off
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
echo 正在请求管理员权限...使用前请关闭杀毒软件
goto UACPrompt
) else ( goto gotAdmin )
:UACPrompt
echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
echo UAC.ShellExecute "%~s0", "", "", "runas", 1 >> "%temp%\getadmin.vbs"
"%temp%\getadmin.vbs"
exit /B
:gotAdmin
::bilibili 果子狸的荔枝果

:B1
@echo off
color 3F
echo %username% 已获取管理员权限
echo.
title windows 10懒人优化还原工具（2019-9-26 国庆快乐）
echo 【功能说明】
echo 本脚本通过注册表优化win10，此为恢复脚本；更新时间：2019-9-26。
echo.
echo 【特别提醒】
echo 使用前请关闭杀毒软件或允许执行。
echo.
echo 第一页
echo 此页为启用服务。
echo 【功能】
echo (1)全部执行
echo (2)启用超级预缓存服务，索引服务，感知服务，备份服务和用户体验
echo (3)启用windows应用商店及所需组件 
echo (4)启用Xbox及组件
echo (5)启用windows defender服务以及防火墙
echo (6)启用windows更新、BITS及备份
echo (7)启用windows诊断以及传递优化
echo (8)启用Cortana小娜
echo.

:on
cd /d %~dp0
choice /c 123456789 /m "请输入编号：(1)全部执行；(2)启用超级预缓存服务，索引服务，感知服务，备份服务和用户体验；(3)启用windows应用商店及所需组件；(4)启用Xbox及组件；(5)启用windows defender服务以及防火墙；(6)启用windows更新、BITS及备份；(7)启用windows诊断以及传递优化；(8)启用Cortana小娜；(9)重新启动计算机，使所有设置生效。；"
if %errorlevel%==1 goto N1
if %errorlevel%==2 goto N2
if %errorlevel%==3 goto N3
if %errorlevel%==4 goto N4
if %errorlevel%==5 goto N5
if %errorlevel%==6 goto N6
if %errorlevel%==7 goto N7
if %errorlevel%==8 goto N8
if %errorlevel%==9 goto N9



:N1
choice /c 12 /m "你确定执行以上操作吗？：(1)确定执行；(2)我手滑了QAQ；"
if %errorlevel%==1 goto NN1
if %errorlevel%==2 goto NN2

:NN2
cls
goto B1

:NN1
cls
echo //启用超级预缓存服务，索引服务，感知服务，备份服务和用户体验。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\spectrum" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SDRSVC" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack" /v  "start" /t reg_dword /d "3" /f


echo //启用windows应用商店及所需组件。(启用后无法使用windows商店一些功能)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppXSvc" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppVClient" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\InstallService" /v  "start" /t reg_dword /d "3" /f


echo //启用Xbox及组件。(启用后无法使用Xbox商店一些功能)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\xbgm" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\xboxgip" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxGipSvc" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /v  "start" /t reg_dword /d "3" /f


echo //启用windows defender服务。(启用后可能导致病毒入侵)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v  "start" /t reg_dword /d "3" /f

echo //启用防火墙。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\mpssvc" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wscsvc" /v  "start" /t reg_dword /d "3" /f


echo //启用windows更新。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UsoSvc " /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WaaSMedicSvc" /v  "start" /t reg_dword /d "3" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv" /v  "WOW64" /f
echo //启用windows备份。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SDRSVC" /v  "start" /t reg_dword /d "3" /f
echo //启用BITS。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BITS" /v  "start" /t reg_dword /d "3" /f


echo //启用windows诊断以及传递优化(如启用，则软件崩溃情况下会出现恢复框，适合办公党)
net stop WdiServiceHost
net stop WdiSystemHost
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DoSvc" /v  "start" /t reg_dword /d "3" /f
goto on
net stop DPS
goto on


echo //启用Cortana小娜。
echo y|reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" 
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" 
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v  "AllowCortana" /t reg_dword /d "1" /f 
goto on

:N2
echo //启用超级预缓存服务，索引服务，感知服务，备份服务。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SysMain" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WSearch" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\spectrum" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SDRSVC" /v  "start" /t reg_dword /d "3" /f
goto on


:N3
echo //启用windows应用商店及所需组件。(启用后无法使用windows商店一些功能)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppXSvc" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AppVClient" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\InstallService" /v  "start" /t reg_dword /d "3" /f
goto on


:N4
echo //启用Xbox及组件。(启用后无法使用Xbox商店一些功能)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\xbgm" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblAuthManager" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XblGameSave" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\xboxgip" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxGipSvc" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\XboxNetApiSvc" /v  "start" /t reg_dword /d "3" /f
goto on



:N5
echo //启用windows defender服务。(启用后可能导致病毒入侵)
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Sense" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WdNisSvc" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WinDefend" /v  "start" /t reg_dword /d "3" /f
echo //启用防火墙。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\mpssvc" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wscsvc" /v  "start" /t reg_dword /d "3" /f
goto on


:N6
echo //启用windows更新。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\UsoSvc " /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv" /v  "start" /t reg_dword /d "3" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WaaSMedicSvc" /v  "start" /t reg_dword /d "3" /f
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\wuauserv" /v  "WOW64" /f
echo //启用windows备份。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SDRSVC" /v  "start" /t reg_dword /d "3" /f
echo //启用BITS。
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BITS" /v  "start" /t reg_dword /d "3" /f


:N7
echo //启用windows诊断以及传递优化
net start WdiServiceHost
net start WdiSystemHost
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DoSvc" /v  "start" /t reg_dword /d "3" /f
net start DPS
goto on



:N8
echo //启用Cortana小娜。
echo y|reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" 
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" 
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v  "AllowCortana" /t reg_dword /d "1" /f 
goto on

:N9
choice /c 12 /m "请输入编号：(1)确定重启；(2)我手滑了QAQ；；"
if %errorlevel%==1 goto BB1
if %errorlevel%==2 goto BB2

:BB1
shutdown/r

:BB2
cls
goto B1
