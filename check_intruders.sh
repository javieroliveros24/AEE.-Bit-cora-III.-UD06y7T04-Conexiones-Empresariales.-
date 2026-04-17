  GNU nano 7.2                               check_intruders.sh *                                M
#!/bin/bash

# =================================================================
# SCRIPT: check_intruders.sh
# DESCRIPCIÓN: Detecta intentos fallidos de SSH y genera reporte.
# RUTA: /home/usuario/scripts/check_intruders.sh
# =================================================================

# 1. Definición de rutas y variables
LOG_FILE="/var/log/auth.log"
REPORT_FILE="alertas.txt"
AHORA=$(date "+%Y-%m-%d %H:%M:%S")

# 2. Encabezado del reporte (Sobrescribe el archivo anterior con >)
echo "--------------------------------------------------" > $REPORT_FILE
echo "INFORME DE SEGURIDAD - INTENTOS FALLIDOS" >> $REPORT_FILE
echo "Generado el: $AHORA" >> $REPORT_FILE
echo "--------------------------------------------------" >> $REPORT_FILE

# 3. Filtrado y Procesamiento
# - grep "Failed password": Busca la cadena literal de error de SSH.
# - tail -n 100: (Opcional) Limita a las últimas entradas para mayor velocidad.
# - awk: Extrae columnas específicas (Fecha, IP, Usuario).
echo "Detalle de intrusiones detectadas:" >> $REPORT_FILE

# Aquí filtramos los fallos.
# En auth.log: $1=Mes, $2=Día, $3=Hora, $11=IP (si el usuario es inválido), $9=Usuario
grep "Failed password" $LOG_FILE | awk '{print $1, $2, $3 " - Usuario intentado: " $9 " desde IP: " $1>

# 4. Conteo matemático de errores
# - wc -l: Cuenta las líneas resultantes del filtro anterior.
TOTAL_ERRORES=$(grep -c "Failed password" $LOG_FILE)

# 5. Resumen final en el reporte
echo "" >> $REPORT_FILE
echo "==================================================" >> $REPORT_FILE
echo "TOTAL DE INTENTOS FALLIDOS DETECTADOS: $TOTAL_ERRORES" >> $REPORT_FILE
echo "==================================================" >> $REPORT_FILE

# Mensaje por consola para el administrador
echo "Análisis completado. Se han detectado $TOTAL_ERRORES intentos. Revisar $REPORT_FILE"