#!/bin/bash

# Script para generar carpetas de forma automática
# Autor: Claude
# Fecha: 2025-10-30

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función para mostrar ayuda
show_help() {
    echo -e "${BLUE}=== Script de Generación de Carpetas ===${NC}"
    echo ""
    echo "Uso:"
    echo "  $0 [OPCIÓN] [ARGUMENTOS]"
    echo ""
    echo "Opciones:"
    echo "  -h, --help              Muestra esta ayuda"
    echo "  -f, --file FILE         Lee nombres de carpetas desde un archivo (una por línea)"
    echo "  -l, --list DIR1 DIR2... Crea carpetas desde una lista de argumentos"
    echo "  -p, --project NAME      Crea estructura de carpetas para un proyecto"
    echo "  -n, --nested PATH       Crea estructura anidada (ej: 'carpeta1/carpeta2/carpeta3')"
    echo "  -d, --dry-run           Muestra qué carpetas se crearían sin crearlas"
    echo ""
    echo "Ejemplos:"
    echo "  $0 -l carpeta1 carpeta2 carpeta3"
    echo "  $0 -f lista_carpetas.txt"
    echo "  $0 -p mi_proyecto"
    echo "  $0 -n 'proyecto/src/components'"
    echo ""
}

# Función para crear una carpeta
create_folder() {
    local folder="$1"
    local dry_run="$2"

    if [ "$dry_run" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} Se crearía: $folder"
        return 0
    fi

    if [ -d "$folder" ]; then
        echo -e "${YELLOW}[EXISTE]${NC} La carpeta ya existe: $folder"
        return 1
    else
        mkdir -p "$folder"
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}[CREADA]${NC} $folder"
            return 0
        else
            echo -e "${RED}[ERROR]${NC} No se pudo crear: $folder"
            return 1
        fi
    fi
}

# Función para crear carpetas desde archivo
create_from_file() {
    local file="$1"
    local dry_run="$2"
    local created=0
    local failed=0

    if [ ! -f "$file" ]; then
        echo -e "${RED}[ERROR]${NC} El archivo no existe: $file"
        return 1
    fi

    echo -e "${BLUE}Leyendo carpetas desde: $file${NC}"
    echo ""

    while IFS= read -r line || [ -n "$line" ]; do
        # Ignorar líneas vacías y comentarios
        if [ -z "$line" ] || [[ "$line" =~ ^[[:space:]]*# ]]; then
            continue
        fi

        create_folder "$line" "$dry_run"
        if [ $? -eq 0 ]; then
            ((created++))
        else
            ((failed++))
        fi
    done < "$file"

    echo ""
    echo -e "${GREEN}Carpetas creadas: $created${NC}"
    if [ $failed -gt 0 ]; then
        echo -e "${YELLOW}Carpetas omitidas/fallidas: $failed${NC}"
    fi
}

# Función para crear carpetas desde lista
create_from_list() {
    local dry_run="$1"
    shift
    local folders=("$@")
    local created=0
    local failed=0

    echo -e "${BLUE}Creando carpetas desde lista${NC}"
    echo ""

    for folder in "${folders[@]}"; do
        create_folder "$folder" "$dry_run"
        if [ $? -eq 0 ]; then
            ((created++))
        else
            ((failed++))
        fi
    done

    echo ""
    echo -e "${GREEN}Carpetas creadas: $created${NC}"
    if [ $failed -gt 0 ]; then
        echo -e "${YELLOW}Carpetas omitidas/fallidas: $failed${NC}"
    fi
}

# Función para crear estructura de proyecto
create_project_structure() {
    local project_name="$1"
    local dry_run="$2"

    echo -e "${BLUE}Creando estructura de proyecto: $project_name${NC}"
    echo ""

    local folders=(
        "$project_name"
        "$project_name/src"
        "$project_name/src/components"
        "$project_name/src/utils"
        "$project_name/src/models"
        "$project_name/tests"
        "$project_name/docs"
        "$project_name/config"
        "$project_name/assets"
        "$project_name/assets/images"
        "$project_name/assets/styles"
    )

    local created=0
    local failed=0

    for folder in "${folders[@]}"; do
        create_folder "$folder" "$dry_run"
        if [ $? -eq 0 ]; then
            ((created++))
        else
            ((failed++))
        fi
    done

    echo ""
    echo -e "${GREEN}Carpetas creadas: $created${NC}"
    if [ $failed -gt 0 ]; then
        echo -e "${YELLOW}Carpetas omitidas/fallidas: $failed${NC}"
    fi
}

# Función para crear estructura anidada
create_nested() {
    local path="$1"
    local dry_run="$2"

    echo -e "${BLUE}Creando estructura anidada${NC}"
    echo ""

    create_folder "$path" "$dry_run"
}

# Main
DRY_RUN=false

if [ $# -eq 0 ]; then
    show_help
    exit 0
fi

case "$1" in
    -h|--help)
        show_help
        exit 0
        ;;
    -f|--file)
        if [ -z "$2" ]; then
            echo -e "${RED}[ERROR]${NC} Debes especificar un archivo"
            exit 1
        fi
        shift
        file="$1"
        shift
        if [ "$1" = "-d" ] || [ "$1" = "--dry-run" ]; then
            DRY_RUN=true
        fi
        create_from_file "$file" "$DRY_RUN"
        ;;
    -l|--list)
        shift
        if [ "$1" = "-d" ] || [ "$1" = "--dry-run" ]; then
            DRY_RUN=true
            shift
        fi
        if [ $# -eq 0 ]; then
            echo -e "${RED}[ERROR]${NC} Debes especificar al menos una carpeta"
            exit 1
        fi
        create_from_list "$DRY_RUN" "$@"
        ;;
    -p|--project)
        if [ -z "$2" ]; then
            echo -e "${RED}[ERROR]${NC} Debes especificar un nombre de proyecto"
            exit 1
        fi
        shift
        project_name="$1"
        shift
        if [ "$1" = "-d" ] || [ "$1" = "--dry-run" ]; then
            DRY_RUN=true
        fi
        create_project_structure "$project_name" "$DRY_RUN"
        ;;
    -n|--nested)
        if [ -z "$2" ]; then
            echo -e "${RED}[ERROR]${NC} Debes especificar una ruta"
            exit 1
        fi
        shift
        path="$1"
        shift
        if [ "$1" = "-d" ] || [ "$1" = "--dry-run" ]; then
            DRY_RUN=true
        fi
        create_nested "$path" "$DRY_RUN"
        ;;
    *)
        echo -e "${RED}[ERROR]${NC} Opción desconocida: $1"
        echo ""
        show_help
        exit 1
        ;;
esac

exit 0
