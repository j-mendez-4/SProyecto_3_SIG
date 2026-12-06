@echo off
setlocal

REM ============================================================
REM Reproyecta y recorta los 16 archivos CSV de LaUnionOSM.
REM Requiere que spatial_reproject.exe y spatial_clip_vector.exe
REM esten disponibles en PATH o en el directorio actual.
REM ============================================================

set "BASE=E:\assignments\Tarea01-Mendez-Johannes"
set "CLIP_POLYGON=E:\assignments\T04\aux.LaUnion.csv"
set "FAILED=0"

echo.
echo ============================================================
echo INICIO DEL PROCESAMIENTO DE LaUnionOSM
echo ============================================================

for %%A in (aeropuer agenbancos bomberos clinicas colegiosdatosmep escuelasdiurnas gasolineras hospitales hoteles poblados) do (
	echo.
	echo ------------------------------------------------------------
	echo Procesando parte categoria %%A
	echo ------------------------------------------------------------

	if not exist "%BASE%\%%A2008wgs84+LaUnion.csv" (
		echo ERROR: No se encontro el archivo de entrada:
		echo "%BASE%\%%A2008wgs84+LaUnion.csv"
		set "FAILED=1"
	) else (
		echo [1/2] Reproyectando a CRTM05...
		spatial_reproject.exe "%BASE%\%%A2008wgs84+LaUnion.csv" "%BASE%\new\%%A2008crtm05+LaUnion.csv" -from wgs84 -to crtm05

		if errorlevel 1 (
			echo ERROR: Fallo la reproyeccion de %%A.
			set "FAILED=1"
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
