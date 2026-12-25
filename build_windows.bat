@echo off
rem Grinder : compilation locale Windows (CMake + Visual Studio 2022)
rem   build_windows.bat           -> dist\Grinder.vst3
rem   build_windows.bat install   -> copie aussi dans C:\Program Files\Common Files\VST3
setlocal
cd /d "%~dp0"
if exist "build\_deps\juce-subbuild" rmdir /s /q "build\_deps\juce-subbuild"
set "HERE=%~dp0"
if not "%HERE:~200%"=="" echo Attention : chemin tres long, risque d'erreur (limite de 260 caracteres de Windows).
cmake -B build -G "Visual Studio 17 2022" -A x64 || goto :err
cmake --build build --config Release || goto :err
if exist dist rmdir /s /q dist
mkdir dist
xcopy /e /i /y "build\Grinder_artefacts\Release\VST3\Grinder.vst3" "dist\Grinder.vst3" >nul || goto :err
echo Termine : dist\Grinder.vst3
if /i "%1"=="install" (
  xcopy /e /i /y "dist\Grinder.vst3" "C:\Program Files\Common Files\VST3\Grinder.vst3" >nul || goto :err
  echo Installe dans C:\Program Files\Common Files\VST3
)
exit /b 0
:err
echo ERREUR de compilation.
exit /b 1
