@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION
SET "pad=." & FOR /L %%i in (1, 1, 10) DO SET "pad=!pad!!pad!"
IF not "%1" == "" (
    SET "children=%2"
    SET "id=%3"
    GOTO :%1
)

CALL LOOM "%~F0" CREATE_TREE 10

%threads%

EXIT /B

:MAIN
FOR /L %%G in (1, 1, 20000) DO (
    SET /A "sum+=%%G"
)
FOR /L %%G in (1, 1, %children%) DO (
    SET "add="
    SET /P "add="
    FOR /F "delims=." %%V in ("!add!") DO SET /A "sum+=%%V"
)
ECHO Total Sum : %sum%
EXIT

:THREAD
FOR /L %%G in (1, 1, 20000) DO (
    SET /A "sum+=%%G"
)
IF not "%children%" == "0" (
    FOR /L %%G in (1, 1, %children%) DO (
        SET "add="
        SET /P "add="
        FOR /F "delims=." %%V in ("!add!") DO SET /A "sum+=%%V"
    )
)
SET "msg=%sum%!pad!"
ECHO(!msg:~0,1021!
EXIT