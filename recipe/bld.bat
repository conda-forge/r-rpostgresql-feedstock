:: MinGW ld prefers the MSVC static libpq.a over the libpq.dll import library
if exist "%LIBRARY_LIB%\libpq.a" del /q "%LIBRARY_LIB%\libpq.a"

"%R%" CMD INSTALL --build . %R_ARGS%
IF %ERRORLEVEL% NEQ 0 exit /B 1
