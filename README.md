# Rino Server Care Toolkit

Rino Server Care Toolkit es un script simple en Bash pensado para tareas básicas de administración en servidores Linux.

Permite:
- Verificar el estado de servicios críticos
- Realizar backups automáticos de carpetas importantes
- Mantener una estructura clara y reutilizable

Es ideal como proyecto inicial para sysadmin, soporte técnico o portfolio IT.

---

## Funcionalidades

### Monitor de servicios
- Verifica si los servicios están activos:
  - SSH
  - Nginx
  - MySQL
  - Docker
- Muestra el estado de forma clara en consola

### Backup automático
- Realiza backup de una carpeta configurada
- Comprime el backup en formato `.tar.gz`
- Agrega fecha y hora al archivo
- Elimina backups antiguos (+7 días)

---

## Estructura

```text
server-care-toolkit/
├── server-care.sh
├── backups/
├── logs/
├── README.md
└── .gitignore