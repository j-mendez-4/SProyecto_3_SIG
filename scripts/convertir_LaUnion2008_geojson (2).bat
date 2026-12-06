@echo off
setlocal

REM ============================================================
REM Convierte a GeoJSON los 18 archivos CSV finales (reproyectados
REM a CRTM05 y recortados) generados por procesar_LaUnionOSM_CRTM05.bat
REM Uso del comando: spatial_csv2geo.exe <input> <output>
REM Requiere que spatial_csv2geo.exe este disponible en PATH o en el
REM directorio actual.
REM ============================================================

set "BASE=E:\assignments\Tarea01-Mendez-Johannes\"
set "FAILED=0"

echo.
echo ============================================================
echo INICIO DE LA CONVERSION A GEOJSON DE LaUnionOSM
echo ============================================================

for %%A in (aeropuer agenbancos bomberos clinicas colegiosdatosmep escuelasdiurnas gasolineras hospitales hoteles poblados) do (
	echo.
	echo ------------------------------------------------------------
	echo Convirtiendo categoria %%A
	echo ------------------------------------------------------------

	if not exist "%BASE%\new\%%A2008crtm05+LaUnion.csv" (
		echo ERROR: No se encontro el archivo de entrada:
		echo "%BASE%\new\%%A2008crtm05+LaUnion.csv"
		set "FAILED=1"
	) else (
		spatial_csv2geo.exe "%BASE%\new\%%A2008crtm05+LaUnion.csv" "%BASE%\new\%%A2008crtm05+LaUnion.geojson"

		if errorlevel 1 (
			echo ERROR: Fallo la conversion de %%A.
			set "FAILED=1"
		) else (
			echo OK: %%A convertido correctamente.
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
