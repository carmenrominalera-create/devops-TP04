# TP04 — Redes y YAML

## Objetivo

Aprender configuración YAML multi-entorno y diagnóstico de conectividad de red.

---

# Estructura

devops-TP04/
├── config/
├── scripts/
├── reports/
└── README.md

---

# YAML multi-entorno

Archivo:

config/app-config.yml

Incluye:

- development
- staging
- production

Configuraciones:
- servidor
- base de datos
- cache
- monitoreo
- logging

---

# Scripts

## diagnostico-red.sh

Verifica:

- interfaces
- rutas
- DNS
- ping
- HTTP
- puertos abiertos

Uso:

bash scripts/diagnostico-red.sh

---

## verificar-config.sh

Lee automáticamente el YAML usando Python.

Uso:

bash scripts/verificar-config.sh

---

# Conceptos aprendidos

- YAML
- configuración multi-entorno
- automatización
- conectividad
- DNS
- HTTP
- puertos
- scripting DevOps
