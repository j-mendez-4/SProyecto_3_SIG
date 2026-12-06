@echo off
setlocal

REM ============================================================
REM Reproyecta y recorta los 16 archivos CSV de LaUnionOSM.
REM Requiere que spatial_reproject.exe y spatial_clip_vector.exe
REM esten disponibles en PATH o en el directorio actual.
REM ============================================================

set "BASE=C:\Users\Johan\SProyecto_3_SIG\1.ogdata\LaUnionOSM\parts"
set "CLIP_POLYGON=E:\assignments\T04\aux.LaUnion.csv"
set "FAILED=0"

echo.
echo ============================================================
echo INICIO DEL PROCESAMIENTO DE LaUnionOSM
echo ============================================================

for %%P in (1 2) do (
    for %%A in (amenity building highway landuse leisure natural residential service waterway) do (
        echo.
        echo ------------------------------------------------------------
        echo Procesando parte %%P - categoria %%A
        echo ------------------------------------------------------------

        if not exist "%BASE%\LaUnionOSM%%P_%%A.csv" (
            echo ERROR: No se encontro el archivo de entrada:
            echo "%BASE%\LaUnionOSM%%P_%%A.csv"
            set "FAILED=1"
        ) else (
            echo [1/2] Reproyectando a CRTM05...
            spatial_reproject.exe "%BASE%\LaUnionOSM%%P_%%A.csv" "%BASE%\LaUnionOSM%%P_%%ACRTM05.csv" -from wgs84 -to crtm05

            if errorlevel 1 (
                echo ERROR: Fallo la reproyeccion de %%P_%%A.
                set "FAILED=1"
            ) else (
                echo [2/2] Recortando con el poligono auxiliar...
                spatial_clip_vector.exe "%BASE%\LaUnionOSM%%P_%%ACRTM05.csv" "%BASE%\LaUnionOSM%%P_%%ACRTM05-trim.csv" -polygon "%CLIP_POLYGON%"

                if errorlevel 1 (
                    echo ERROR: Fallo el recorte de %%P_%%A.
                    set "FAILED=1"
                ) else (
                    echo OK: %%P_%%A completado correctamente.
                )
            )
        )
    )
)

echo.
echo ============================================================
if "%FAILED%"=="0" (
    echo PROCESAMIENTO FINALIZADO: todos los archivos se procesaron correctamente.
) else (
    echo PROCESAMIENTO FINALIZADO CON ERRORES.
    echo Revise los mensajes anteriores para identificar los archivos que fallaron.
)
echo ============================================================
echo.

endlocal
pause
