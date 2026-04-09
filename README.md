# Linux Backup & Maintenance Automation Script 🐧

Este proyecto consiste en un script robusto desarrollado en **Bash** diseñado para automatizar el ciclo de vida de los respaldos de directorios críticos en entornos Linux. El objetivo es garantizar la disponibilidad de los datos optimizando el espacio en disco de forma desatendida.

## 🚀 Funcionalidades
* **Compresión Eficiente:** Utiliza `tar` con algoritmos de compresión `gzip` para minimizar el uso de almacenamiento.
* **Gestión de Logs:** Registra cada ejecución, éxito o error con marcas de tiempo detalladas para auditoría.
* **Rotación Automática (Retention Policy):** Implementa lógica de limpieza para eliminar automáticamente backups con una antigüedad superior a 7 días.
* **Automatización con Cron:** Configurado para ejecutarse programadamente sin intervención humana.

## 🛠️ Detalles Técnicos

### Comandos Principales Utilizados:
* `tar -czf`: Creación de archivos comprimidos.
* `find ... -mtime +7 -exec rm {}`: Localización y purga de archivos antiguos basada en metadatos del sistema de archivos.
* `mkdir -p`: Creación de estructuras de directorios recursivas con validación de existencia previa.
* `2>>`: Redirección de *Standard Error* (stderr) a archivos de log para troubleshooting.

### Estructura de Archivos
```text
.
├── backup_profesional.sh  # Script principal
├── README.md              # Documentación técnica
└── logs/                  # Registro de actividad (generado automáticamente)

---

##Instalación y Uso

### 1. Clonación y Permisos

Primero, descargá el proyecto y otorgá permisos de ejecución al script:

```bash
git clone https://github.com/tu-usuario/nombre-del-repo.git
cd nombre-del-repo
chmod +x backup_profesional.sh
```

### 2. Configuración de Variables

Editá el archivo `backup_profesional.sh` para ajustar las rutas según tu necesidad:

```bash
nano backup_profesional.sh
```

Configurá los siguientes campos:

- `SOURCE_DIR`: Directorio que contiene los datos a respaldar.
- `BACKUP_DIR`: Directorio donde se guardarán los comprimidos.

### 3. Ejecución de Prueba

Verificá que el script funciona correctamente ejecutándolo manualmente:

```bash
./backup_profesional.sh
```

Podés revisar el log generado con:

```bash
cat /tu/ruta/backup_log.txt
```

### 4. Automatización con Crontab

Para que el backup sea autónomo, programá la tarea en el sistema:

1. Abrí el editor de cron:

```bash
crontab -e
```

2. Agregá la siguiente línea al final del archivo (se ejecutará todos los días a las 03:00 AM):

```bash
0 3 * * * /ruta/completa/al/script/backup_profesional.sh
```

3. Guardá y cerrá el editor. Podés verificar que la tarea quedó registrada con:

```bash
crontab -l
```
