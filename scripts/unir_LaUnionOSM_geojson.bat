@echo off
setlocal

REM ============================================================
REM Convierte a GeoJSON los 18 archivos CSV finales (reproyectados
REM a CRTM05 y recortados) generados por procesar_LaUnionOSM_CRTM05.bat
REM Uso del comando: spatial_csv2geo.exe <input> <output>
REM Requiere que spatial_csv2geo.exe este disponible en PATH o en el
REM directorio actual.
REM ============================================================

set "BASE=C:\Users\Johan\SProyecto_3_SIG\1.ogdata\LaUnionOSM\parts"
set "FAILED=0"

echo.
echo ============================================================
echo INICIO DE LA Union
echo ============================================================

for %%A in (amenity building highway landuse leisure natural residential service waterway) do (

	echo ------------------------------------------------------------
	echo Convirtiendo categoria %%A
	echo ------------------------------------------------------------

	if not exist "%BASE%\LaUnionOSM1_%%ACRTM05-trim.csv" (
		echo ERROR: No se encontro uno de los dos archivos de entrada
		set "FAILED=1"
	) else (
		spatial_merge_vector.exe "%BASE%\LaUnionOSM1_%%ACRTM05-trim.csv" "%BASE%\LaUnionOSM2_%%ACRTM05-trim.csv" "%BASE%\LaUnion_%%ACRTM05-trim.csv"

		if errorlevel 1 (
			echo ERROR: Fallo la conversion de _%%A.
			set "FAILED=1"
		) else (
			echo OK: _%%A convertido correctamente.
		)
	)
)

echo.
echo ============================================================
if "%FAILED%"=="0" (
    echo CONVERSION FINALIZADA: todos los archivos se convirtieron correctamente.
) else (
    echo CONVERSION FINALIZADA CON ERRORES.
    echo Revise los mensajes anteriores para identificar los archivos que fallaron.
)
echo ============================================================
echo.

endlocal
pause
