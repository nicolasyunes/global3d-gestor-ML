@echo off
REM Tarea del gestor ML (dia de por medio): registra ventas de ML en Supabase y compara precio/stock con ML.
REM No usa Claude (cero tokens). Deja el registro en logs\diaria.log
cd /d "%~dp0.."
set PYTHONUTF8=1
if not exist logs mkdir logs
echo ================ %date% %time% ================>> logs\diaria.log
echo [1/4] Registrar ventas>> logs\diaria.log
py tools\ventas.py registrar --dias 30 >> logs\diaria.log 2>&1
echo [2/4] Estado de envios y fecha limite de despacho>> logs\diaria.log
py tools\ventas.py despachos >> logs\diaria.log 2>&1
REM Solo informa diferencias. Agregar --aplicar cuando el dueno apruebe los precios.
echo [3/4] Comparar precio y stock (sin cambiar ML)>> logs\diaria.log
py tools\sync.py >> logs\diaria.log 2>&1
echo [4/4] Productos de la web sin publicar en ML>> logs\diaria.log
py tools\db.py pendientes >> logs\diaria.log 2>&1
echo Fin>> logs\diaria.log
