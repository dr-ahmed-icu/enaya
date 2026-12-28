@echo off
chcp 437 >nul
setlocal EnableExtensions
title Enaya Studio setup
cd /d "%~dp0"
set "ROOT=%~dp0EnayaStudio_App"
set "PARTS=%~dp0EnayaStudio_App_parts"
set "LOG=%~dp0setup-log.txt"
echo Enaya Studio setup log> "%LOG%"
echo started %DATE% %TIME%>> "%LOG%"
call :say "=============================================="
call :say " Enaya Studio setup - download and run"
call :say "=============================================="
call :say "Folder: %ROOT%"
call :say "Download about 218 MB, one time only."
call :say "Log file: %LOG%"
call :say ""
where curl >nul 2>&1
if errorlevel 1 goto :nocurl
where powershell >nul 2>&1
if errorlevel 1 goto :nops
if exist "%PARTS%" goto :haveparts
mkdir "%PARTS%" >nul 2>&1
:haveparts
if not exist "%PARTS%" goto :nodirparts
if exist "%ROOT%" goto :haveroot
mkdir "%ROOT%" >nul 2>&1
:haveroot
if not exist "%ROOT%" goto :nodirroot
call :say ""
call :say "---- package Z1: 8 part(s), 182540175 bytes ----"
call :part Z1 00 1cvHOICINrGfHon1Sh6MgL-txg2uPEaVB 25000000
if errorlevel 1 goto :badpart
call :part Z1 01 1W6iigXb-gYliLoz4lV44yt62U-HgdGEd 25000000
if errorlevel 1 goto :badpart
call :part Z1 02 1bJoYCjfqxALp5uJKwNpfBJSlOMe0XfA2 25000000
if errorlevel 1 goto :badpart
call :part Z1 03 1CstIhT1WtC8NE4pgjFoOj86CGaNOCZt7 25000000
if errorlevel 1 goto :badpart
call :part Z1 04 171qSpuu8ypaaMoxro2RnSXYaedjmpbTA 25000000
if errorlevel 1 goto :badpart
call :part Z1 05 16RYQMJP5I-A_XFv2nM-S-J50T2K6iagF 25000000
if errorlevel 1 goto :badpart
call :part Z1 06 1-ktCLF-vneYaCnmKlgbWrydgnuAfU8il 25000000
if errorlevel 1 goto :badpart
call :part Z1 07 1sDztFdR5qiM6672gK0Eptst_TPJkWzpq 7540175
if errorlevel 1 goto :badpart
if exist "%PARTS%\Z1.zip" del /q "%PARTS%\Z1.zip" >nul 2>&1
copy /b "%PARTS%\Z1_p00" + "%PARTS%\Z1_p01" + "%PARTS%\Z1_p02" + "%PARTS%\Z1_p03" + "%PARTS%\Z1_p04" + "%PARTS%\Z1_p05" + "%PARTS%\Z1_p06" + "%PARTS%\Z1_p07" "%PARTS%\Z1.zip" >nul
if errorlevel 1 goto :badcopy
for %%A in ("%PARTS%\Z1.zip") do set "GOT=%%~zA"
call :say "  Z1 assembled size: %GOT% bytes (expected 182540175)"
if not "%GOT%"=="182540175" goto :badsize
set "HASH="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "%PARTS%\Z1.zip" SHA256') do if not defined HASH set "HASH=%%H"
set "HASH=%HASH: =%"
call :say "  Z1 sha256: %HASH%"
if /i not "%HASH%"=="b60a7faa9f5f4c73746059cbd0f522d1d23b8c49c8e6c9d69ba84f698c58347f" goto :badhash
if not exist "%ROOT%" mkdir "%ROOT%" >nul 2>&1
if not exist "%ROOT%" goto :nodirroot
call :say "  extracting Z1 ..."
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%PARTS%\Z1.zip' -DestinationPath '%ROOT%' -Force" >>"%LOG%" 2>&1
if errorlevel 1 goto :badunzip
if not exist "%ROOT%\EnayaStudio\python\Lib\site-packages\cv2\__init__.py" goto :badprobe
call :say "  Z1 extracted ok"
del /q "%PARTS%\Z1.zip" >nul 2>&1
call :say ""
call :say "---- package Z2: 1 part(s), 11777923 bytes ----"
call :part Z2 00 1M0qCfN8SJ8AoHQjBYq-RPWw9heAK5K36 11777923
if errorlevel 1 goto :badpart
if exist "%PARTS%\Z2.zip" del /q "%PARTS%\Z2.zip" >nul 2>&1
copy /b "%PARTS%\Z2_p00" "%PARTS%\Z2.zip" >nul
if errorlevel 1 goto :badcopy
for %%A in ("%PARTS%\Z2.zip") do set "GOT=%%~zA"
call :say "  Z2 assembled size: %GOT% bytes (expected 11777923)"
if not "%GOT%"=="11777923" goto :badsize
set "HASH="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "%PARTS%\Z2.zip" SHA256') do if not defined HASH set "HASH=%%H"
set "HASH=%HASH: =%"
call :say "  Z2 sha256: %HASH%"
if /i not "%HASH%"=="b1ca54ab9a2fc2a892b7bc172ecba4ad0621674cf3019d293a3cccf14c9969f0" goto :badhash
if not exist "%ROOT%" mkdir "%ROOT%" >nul 2>&1
if not exist "%ROOT%" goto :nodirroot
call :say "  extracting Z2 ..."
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%PARTS%\Z2.zip' -DestinationPath '%ROOT%' -Force" >>"%LOG%" 2>&1
if errorlevel 1 goto :badunzip
if not exist "%ROOT%\EnayaStudio\python\python.exe" goto :badprobe
call :say "  Z2 extracted ok"
del /q "%PARTS%\Z2.zip" >nul 2>&1
call :say ""
call :say "---- package Z3: 1 part(s), 24073261 bytes ----"
call :part Z3 00 13rD7ICgHq9wgHfJN9lK0BUIX9OJxOOS- 24073261
if errorlevel 1 goto :badpart
if exist "%PARTS%\Z3.zip" del /q "%PARTS%\Z3.zip" >nul 2>&1
copy /b "%PARTS%\Z3_p00" "%PARTS%\Z3.zip" >nul
if errorlevel 1 goto :badcopy
for %%A in ("%PARTS%\Z3.zip") do set "GOT=%%~zA"
call :say "  Z3 assembled size: %GOT% bytes (expected 24073261)"
if not "%GOT%"=="24073261" goto :badsize
set "HASH="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "%PARTS%\Z3.zip" SHA256') do if not defined HASH set "HASH=%%H"
set "HASH=%HASH: =%"
call :say "  Z3 sha256: %HASH%"
if /i not "%HASH%"=="f2950285baefa7cd6afff8759b2795661c364564fab0686bd55a59d2fdb88a6b" goto :badhash
if not exist "%ROOT%" mkdir "%ROOT%" >nul 2>&1
if not exist "%ROOT%" goto :nodirroot
call :say "  extracting Z3 ..."
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%PARTS%\Z3.zip' -DestinationPath '%ROOT%' -Force" >>"%LOG%" 2>&1
if errorlevel 1 goto :badunzip
if not exist "%ROOT%\EnayaStudio\main.py" goto :badprobe
call :say "  Z3 extracted ok"
del /q "%PARTS%\Z3.zip" >nul 2>&1
call :say ""
call :say "---- package Z4: 1 part(s), 41908 bytes ----"
call :part Z4 00 1xKQ8UYaqiIcwo-e_htAe1EP9j8dLWNJt 41908
if errorlevel 1 goto :badpart
if exist "%PARTS%\Z4.zip" del /q "%PARTS%\Z4.zip" >nul 2>&1
copy /b "%PARTS%\Z4_p00" "%PARTS%\Z4.zip" >nul
if errorlevel 1 goto :badcopy
for %%A in ("%PARTS%\Z4.zip") do set "GOT=%%~zA"
call :say "  Z4 assembled size: %GOT% bytes (expected 41908)"
if not "%GOT%"=="41908" goto :badsize
set "HASH="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "%PARTS%\Z4.zip" SHA256') do if not defined HASH set "HASH=%%H"
set "HASH=%HASH: =%"
call :say "  Z4 sha256: %HASH%"
if /i not "%HASH%"=="ee1ef48f9d114e26654fd43fb9b03970745ce31af983be47f2a060fbb42dea2b" goto :badhash
if not exist "%ROOT%" mkdir "%ROOT%" >nul 2>&1
if not exist "%ROOT%" goto :nodirroot
call :say "  extracting Z4 ..."
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%PARTS%\Z4.zip' -DestinationPath '%ROOT%' -Force" >>"%LOG%" 2>&1
if errorlevel 1 goto :badunzip
if not exist "%ROOT%\EnayaStudio\enaya\ui.py" goto :badprobe
call :say "  Z4 extracted ok"
del /q "%PARTS%\Z4.zip" >nul 2>&1
call :say ""
call :say "---- package Z5: 1 part(s), 41561 bytes ----"
call :part Z5 00 1AcpipJybhiYoSzIMULgd_oQ-eYq3NOsf 41561
if errorlevel 1 goto :badpart
if exist "%PARTS%\Z5.zip" del /q "%PARTS%\Z5.zip" >nul 2>&1
copy /b "%PARTS%\Z5_p00" "%PARTS%\Z5.zip" >nul
if errorlevel 1 goto :badcopy
for %%A in ("%PARTS%\Z5.zip") do set "GOT=%%~zA"
call :say "  Z5 assembled size: %GOT% bytes (expected 41561)"
if not "%GOT%"=="41561" goto :badsize
set "HASH="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "%PARTS%\Z5.zip" SHA256') do if not defined HASH set "HASH=%%H"
set "HASH=%HASH: =%"
call :say "  Z5 sha256: %HASH%"
if /i not "%HASH%"=="d14e768aa7b1ec84671ef4025600a52b0b85b60b78aa82c2301ed3959b739cf8" goto :badhash
if not exist "%ROOT%" mkdir "%ROOT%" >nul 2>&1
if not exist "%ROOT%" goto :nodirroot
call :say "  extracting Z5 ..."
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%PARTS%\Z5.zip' -DestinationPath '%ROOT%' -Force" >>"%LOG%" 2>&1
if errorlevel 1 goto :badunzip
if not exist "%ROOT%\EnayaStudio\enaya\pipeline.py" goto :badprobe
call :say "  Z5 extracted ok"
del /q "%PARTS%\Z5.zip" >nul 2>&1
call :say ""
call :say "---- package Z6: 1 part(s), 22625347 bytes ----"
call :part Z6 00 1ekHhueAJzrPh8F1o-aYg8jn7-3l_dyrA 22625347
if errorlevel 1 goto :badpart
if exist "%PARTS%\Z6.zip" del /q "%PARTS%\Z6.zip" >nul 2>&1
copy /b "%PARTS%\Z6_p00" "%PARTS%\Z6.zip" >nul
if errorlevel 1 goto :badcopy
for %%A in ("%PARTS%\Z6.zip") do set "GOT=%%~zA"
call :say "  Z6 assembled size: %GOT% bytes (expected 22625347)"
if not "%GOT%"=="22625347" goto :badsize
set "HASH="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "%PARTS%\Z6.zip" SHA256') do if not defined HASH set "HASH=%%H"
set "HASH=%HASH: =%"
call :say "  Z6 sha256: %HASH%"
if /i not "%HASH%"=="ed290fe3ca68668b1e31d7cb2fb839e5f3b9fe7f8bd96f6bd7e019072c005946" goto :badhash
if not exist "%ROOT%" mkdir "%ROOT%" >nul 2>&1
if not exist "%ROOT%" goto :nodirroot
call :say "  extracting Z6 ..."
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%PARTS%\Z6.zip' -DestinationPath '%ROOT%' -Force" >>"%LOG%" 2>&1
if errorlevel 1 goto :badunzip
if not exist "%ROOT%\EnayaStudio\ort_dml\onnxruntime\capi\DirectML.dll" goto :badprobe
call :say "  Z6 extracted ok"
del /q "%PARTS%\Z6.zip" >nul 2>&1
if not exist "%ROOT%\EnayaStudio\python\pythonw.exe" goto :badprobe
call :say ""
call :say "Done. Starting the app ..."
start "" "%ROOT%\EnayaStudio\python\pythonw.exe" "%ROOT%\EnayaStudio\main.py"
call :say "If the window did not open: run %ROOT%\EnayaStudio\RUN-DEBUG.bat"
call :say "and send setup-log.txt from this folder."
timeout /t 15 >nul
exit /b 0

:say
echo %~1
>>"%LOG%" echo %~1
exit /b 0

:part
set "LY=%~1"
set "IDX=%~2"
set "FID=%~3"
set "FSZ=%~4"
set "DEST=%PARTS%\%LY%_p%IDX%"
set /a TRY=0
:partloop
set /a TRY+=1
if exist "%DEST%" goto :partcheck
call :say "  downloading %LY%_%IDX% (try %TRY% of 3)"
curl -L --fail --retry 3 --retry-delay 2 --connect-timeout 20 -o "%DEST%" "https://drive.usercontent.google.com/download?id=%FID%&export=download&confirm=t" >>"%LOG%" 2>&1
if errorlevel 1 goto :partbad
:partcheck
for %%A in ("%DEST%") do set "GOT=%%~zA"
if "%GOT%"=="%FSZ%" goto :partok
call :say "  ERROR part %LY%_%IDX% is %GOT% bytes, expected %FSZ% - deleting and retrying (%TRY% of 3)"
del /q "%DEST%" >nul 2>&1
if %TRY% LSS 3 goto :partloop
call :say "  ERROR part %LY%_%IDX% still wrong after 3 tries."
exit /b 1
:partbad
call :say "  ERROR download of %LY%_%IDX% failed (try %TRY% of 3)"
del /q "%DEST%" >nul 2>&1
if %TRY% LSS 3 goto :partloop
call :say "  ERROR could not download %LY%_%IDX% after 3 tries."
exit /b 1
:partok
call :say "  %LY%_%IDX% ok (%GOT% bytes)"
exit /b 0

:nocurl
call :say ""
call :say "FAILED: curl was not found. Windows 10 (updated) or Windows 11 is required."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:nops
call :say ""
call :say "FAILED: PowerShell was not found. Windows 10 or Windows 11 is required."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:nodirparts
call :say ""
call :say "FAILED: Could not create the parts folder EnayaStudio_App_parts next to this file."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:nodirroot
call :say ""
call :say "FAILED: Could not create the app folder EnayaStudio_App next to this file."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:badpart
call :say ""
call :say "FAILED: A part could not be downloaded intact. See the line above for its name and size. Run again to resume."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:badcopy
call :say ""
call :say "FAILED: Assembling the parts into a zip failed."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:badsize
call :say ""
call :say "FAILED: The assembled zip has the wrong size (see the two numbers above)."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:badhash
call :say ""
call :say "FAILED: The assembled zip has the wrong SHA256 (see the line above). Nothing was extracted."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:badunzip
call :say ""
call :say "FAILED: Extraction failed. Make sure EnayaStudio_App exists and is writable, then run again."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
:badprobe
call :say ""
call :say "FAILED: A file that should be inside the package is missing after extraction."
call :say "Folder: %ROOT%"
call :say "Nothing was launched."
call :say "Please send setup-log.txt from this folder."
pause
exit /b 1
