@echo off
setlocal

set EXPECTED_SHA256=5dec3b623ce0171f802c93e5452d237f38aee6f210ae8ac676ece4542a21d731

if "%PROCESSOR_ARCHITECTURE%"=="AMD64" (
    set TOOL_DIR=build_tools\Windows-x86_64
) else (
    set TOOL_DIR=build_tools\Windows-x86
)

if exist s3demo.p del s3demo.p
if exist s3demo.bin del s3demo.bin
if exist s3demo.log del s3demo.log
if exist s3demo.lst del s3demo.lst

echo Assembling s3demo.asm using %TOOL_DIR%\asw.exe...
"%TOOL_DIR%\asw.exe" -xx -n -q -A -L -U -E -i . s3demo.asm
if not exist s3demo.p (
    echo Assembly failed! See s3demo.log for details.
    type s3demo.log
    exit /b 1
)

"%TOOL_DIR%\p2bin.exe" -p=FF s3demo.p s3demo.bin
del s3demo.p

for /f "skip=1 tokens=1" %%H in ('certutil -hashfile s3demo.bin SHA256') do (
    set BUILT_SHA256=%%H
    goto :check
)

:check
echo Built SHA-256:    %BUILT_SHA256%
echo Expected SHA-256: %EXPECTED_SHA256%
if /i "%BUILT_SHA256%"=="%EXPECTED_SHA256%" (
    echo SUCCESS: s3demo.bin is BIT-PERFECT!
    exit /b 0
) else (
    echo WARNING: Built ROM hash differs from original Dec 22, 1993 demo ROM.
    exit /b 1
)
