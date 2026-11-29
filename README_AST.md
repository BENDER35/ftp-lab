# ftp-lab

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

> Documentación en castellán, inglés y bable/asturianu.

## Descripción

Cliente FTP interactivo multiplataforma (Windows / Linux / macOS) y servidor local opcional, pensados pa aprender ciberseguridad en tu propia rede. Todo está escrito con la biblioteca estándar de Python (l’ cliente non tiene dependencias externas).

## Ficheros principales

- `ftp_lab.py`
- `lab_server.py`
- `scripts/verify_mirror.sh`


## Requisitos

- Git y un terminal con Bash (Linux, macOS o WSL).
- Python 3 o PowerShell, según el script.
- Permisos d’execución: `chmod +x *.sh`.

## Instalación

```bash
git clone https://github.com/BENDER35/ftp-lab.git
cd ftp-lab
chmod +x *.sh scripts/*.sh 2>/dev/null || true
```

## Usu

```bash
git clone https://github.com/BENDER35/ftp-lab.git
cd ftp-lab
python3 -m pip install -r requirements-dev.txt   # solo para el servidor local
py -m pip install -r requirements-dev.txt        # solo para el servidor local
```

Usa siempres `--help` pa ver les opciones reales.

## Espeyu automáticu

Sincronización bidireccional GitHub ↔ GitLab con GitHub Actions y GitLab CI. Los tokens guárden(se) como secretos (`GITLAB_TOKEN` en GitHub, `GH_TOKEN` en GitLab).

- GitHub: `BENDER35/ftp-lab`
- GitLab: `BENDER_5000/ftp-lab`

Pa forzar una sincronización manual, executa `scripts/mirror-to-gitlab.sh` o `scripts/mirror-to-github.sh`.

## Llicencia

Mira el ficheru `LICENSE` del repositoriu.
