# Script Generador de Carpetas

Script en bash para generar carpetas de forma automática y flexible.

## Características

- ✅ Crear carpetas desde línea de comandos
- ✅ Crear carpetas desde un archivo de texto
- ✅ Generar estructura completa de proyecto
- ✅ Crear carpetas anidadas
- ✅ Modo dry-run para previsualizar cambios
- ✅ Salida con colores para mejor visualización
- ✅ Manejo de errores y validaciones

## Instalación

```bash
# Clonar el repositorio
git clone https://github.com/Lunanegra19/decimationhoudini.git
cd decimationhoudini

# Dar permisos de ejecución al script
chmod +x generate_folders.sh
```

## Uso

### Ver ayuda

```bash
./generate_folders.sh --help
```

### Crear carpetas desde lista de argumentos

```bash
./generate_folders.sh -l carpeta1 carpeta2 carpeta3
```

### Crear carpetas desde archivo

Primero crea un archivo de texto con los nombres de las carpetas (una por línea):

```bash
# Usando el archivo de ejemplo incluido
./generate_folders.sh -f folders_example.txt
```

Formato del archivo:
```txt
# Comentarios empiezan con #
carpeta1
carpeta2/subcarpeta
carpeta3
```

### Generar estructura de proyecto

Crea una estructura completa de carpetas para un proyecto:

```bash
./generate_folders.sh -p mi_proyecto
```

Esto generará:
```
mi_proyecto/
├── src/
│   ├── components/
│   ├── utils/
│   └── models/
├── tests/
├── docs/
├── config/
└── assets/
    ├── images/
    └── styles/
```

### Crear carpetas anidadas

```bash
./generate_folders.sh -n 'proyecto/src/components/header'
```

### Modo Dry-Run

Previsualiza qué carpetas se crearían sin crearlas realmente:

```bash
./generate_folders.sh -l carpeta1 carpeta2 -d
./generate_folders.sh -f folders_example.txt --dry-run
./generate_folders.sh -p mi_proyecto -d
```

## Ejemplos Prácticos

### Ejemplo 1: Organizar descargas

```bash
./generate_folders.sh -l documentos imagenes videos musica archivos
```

### Ejemplo 2: Estructura de desarrollo web

```bash
./generate_folders.sh -p mi-web
```

### Ejemplo 3: Carpetas de backup mensuales

```bash
./generate_folders.sh -n 'backup/2025/octubre'
./generate_folders.sh -n 'backup/2025/noviembre'
./generate_folders.sh -n 'backup/2025/diciembre'
```

### Ejemplo 4: Desde archivo personalizado

Crea un archivo `mis_carpetas.txt`:
```txt
trabajo/proyectos/proyecto1
trabajo/proyectos/proyecto2
personal/fotos/2025
personal/documentos
```

Luego ejecuta:
```bash
./generate_folders.sh -f mis_carpetas.txt
```

## Opciones

| Opción | Descripción |
|--------|-------------|
| `-h, --help` | Muestra la ayuda |
| `-f, --file FILE` | Lee nombres de carpetas desde un archivo |
| `-l, --list DIR1 DIR2...` | Crea carpetas desde una lista de argumentos |
| `-p, --project NAME` | Crea estructura de carpetas para un proyecto |
| `-n, --nested PATH` | Crea estructura anidada de carpetas |
| `-d, --dry-run` | Modo de previsualización sin crear carpetas |

## Códigos de Color

El script utiliza colores para facilitar la lectura:

- 🔵 **Azul**: Mensajes informativos
- 🟢 **Verde**: Operaciones exitosas
- 🟡 **Amarillo**: Advertencias (carpetas existentes, dry-run)
- 🔴 **Rojo**: Errores

## Características Técnicas

- Ignora líneas vacías y comentarios en archivos
- Verifica si las carpetas ya existen antes de crearlas
- Usa `mkdir -p` para crear estructuras anidadas automáticamente
- Cuenta y reporta carpetas creadas y omitidas
- Validación de argumentos y manejo de errores

## Requisitos

- Bash 4.0 o superior
- Permisos de escritura en el directorio donde se ejecuta

## Solución de Problemas

### "Permission denied"

```bash
chmod +x generate_folders.sh
```

### Las carpetas no se crean

Verifica que tienes permisos de escritura en el directorio:
```bash
ls -la
```

### Probar sin modificar nada

Usa el modo dry-run para ver qué pasaría:
```bash
./generate_folders.sh -l test1 test2 -d
```

## Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -m 'Agregar nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Abre un Pull Request

## Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## Autor

Creado con ❤️ por Claude

## Changelog

### v1.0.0 (2025-10-30)
- Versión inicial
- Soporte para crear carpetas desde lista, archivo, proyecto y anidadas
- Modo dry-run
- Salida con colores
