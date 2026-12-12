# Mirror Status
- GitHub: https://github.com/BENDER35/sc_lab_ftp_loc
- GitLab: https://gitlab.com/BENDER_5000/sc_lab_ftp_loc

This project is mirrored between GitHub and GitLab for backup and accessibility.


[![Mirror a GitLab](https://github.com/BENDER35/ftp-lab/actions/workflows/mirror.yml/badge.svg)](https://github.com/BENDER35/ftp-lab/actions/workflows/mirror.yml)
[![Pipeline en GitLab](https://gitlab.com/BENDER_5000/ftp-lab/badges/-/pipeline.svg)](https://gitlab.com/BENDER_5000/ftp-lab/-/pipelines)

Cliente FTP interactivo **multiplataforma (Windows / Linux / macOS)** y servidor local opcional, pensados para **aprender ciberseguridad en tu propia red**. Todo está escrito con la biblioteca estándar de Python (el cliente no tiene dependencias externas).

> ⚠️ **Aviso ético y legal:** usa esta herramienta **únicamente contra equipos propios o con autorización explícita**. El FTP clásico envía usuario y contraseña en texto plano. No lo utilices en sistemas de terceros ni para escanear, explotar o acceder sin permiso. Esto es un laboratorio didáctico, no una herramienta de ataque.

## Contenido

| Archivo | Descripción |
|---|---|
| `ftp_lab.py` | Cliente FTP/FTPS interactivo (comandos tipo `ftp` clásico). |
| `lab_server.py` | Servidor FTP local para practicar (requiere `pyftpdlib`). |
| `profiles.ini.example` | Ejemplo de perfiles de conexión. |
| `docs/GUIA_DIDACTICA_ES.md` | Guía didáctica en español. |
| `docs/TEACHING_GUIDE_EN.md` | Teaching guide in English. |
| `docs/GUIA_DIDACTICA_AST.md` | Guía didáctica n'asturianu (bable). |
| `.github/workflows/mirror.yml` | Espejo automático GitHub → GitLab. |
| `.gitlab-ci.yml` | Espejo automático GitLab → GitHub. |
| `scripts/verify_mirror.sh` | Comprobación de que ambos espejos están sincronizados. |

## Instalación

Necesitas **Python 3.8 o superior**.

**Linux / macOS**
```bash
git clone https://github.com/BENDER35/ftp-lab.git
cd ftp-lab
python3 -m pip install -r requirements-dev.txt   # solo para el servidor local
```

**Windows (PowerShell)**
```powershell
git clone https://github.com/BENDER35/ftp-lab.git
cd ftp-lab
py -m pip install -r requirements-dev.txt        # solo para el servidor local
```

El cliente `ftp_lab.py` **no necesita instalar nada**.

## Inicio rápido

### 1. Levantar el servidor de prácticas (solo localhost)

```bash
python3 lab_server.py --root ./ftp_root --user labuser --password labpass --allow-write
```

Por defecto escucha en `127.0.0.1:2121` y **no es accesible desde fuera**. Para probar desde otro equipo de tu red local añade `--allow-lan` (el servidor pasa a escuchar en `0.0.0.0`). No lo expongas a Internet.

### 2. Conectar con el cliente

```bash
python3 ftp_lab.py --host 127.0.0.1 --port 2121 --user labuser --password labpass
```

Si omites `--password`, se te pedirá de forma segura. Dentro del cliente:

```
ftp:labuser@127.0.0.1> help
ftp:labuser@127.0.0.1> pwd
ftp:labuser@127.0.0.1> ls
ftp:labuser@127.0.0.1> mkdirPractica
ftp:labuser@127.0.0.1> put README.md README_copia.md
ftp:labuser@127.0.0.1> get README_copia.md
ftp:labuser@127.0.0.1> quit
```

### 3. Modo no interactivo y registro

```bash
python3 ftp_lab.py --host 127.0.0.1 --port 2121 --user labuser --password labpass \
  --command pwd --command ls --log sesion.log
```

### 4. Perfiles guardados

Copia `profiles.ini.example` a `profiles.ini`, edita los valores y conecta con:

```bash
python3 ftp_lab.py --profile laboratorio
```

### 5. FTPS (FTP sobre TLS)

Genera un certificado auto-firmado para el laboratorio:

```bash
openssl req -x509 -newkey rsa:2048 -nodes -keyout key.pem -out cert.pem -days 30 -subj '/CN=localhost'
python3 lab_server.py --tls --cert cert.pem --key key.pem --allow-write
python3 ftp_lab.py --host 127.0.0.1 --port 2121 --user labuser --password labpass --secure --no-verify-ssl
```

`--no-verify-ssl` **solo** se usa con certificados auto-firmados propios; en un entorno real se debe verificar el certificado.

## Comandos del cliente

| Comando | Uso | Qué hace |
|---|---|---|
| `pwd` | `pwd` | Directorio actual en el servidor |
| `ls` / `dir` | `ls [ruta]` | Lista archivos |
| `cd` | `cd <ruta>` | Cambia de directorio |
| `get` | `get <remoto> [local]` | Descarga un archivo |
| `put` | `put <local> [remoto]` | Sube un archivo |
| `mkdir` / `rmdir` | `mkdir <nombre>` | Crea / borra directorios |
| `delete` | `delete <archivo>` | Borra un archivo remoto |
| `rename` | `rename <viejo> <nuevo>` | Renombra un archivo |
| `size` | `size <archivo>` | Muestra el tamaño |
| `binary` / `ascii` | `binary` | Modo de transferencia |
| `passive` / `active` | `passive` | Modo de conexión de datos |
| `status` / `debug` | `status` | Estado y depuración del protocolo |
| `quit` / `exit` / `bye` | `quit` | Cierra la sesión |

## Guías didácticas

- 🇪🇸 [Español](docs/GUIA_DIDACTICA_ES.md)
- 🇬🇧 [English](docs/TEACHING_GUIDE_EN.md)
- 🇪🇸 [Asturianu / bable](docs/GUIA_DIDACTICA_AST.md)

## Espejo bidireccional GitHub ⇄ GitLab

- GitHub → GitLab: `.github/workflows/mirror.yml` (push en cualquier rama o tag).
- GitLab → GitHub: `.gitlab-ci.yml` (push en cualquier rama o tag).
- Ambos usan `git push --mirror`. Cuando los repositorios ya están igualados el push es un **no-op**, por lo que **no hay bucles infinitos**.
- Secretos necesarios: `GITLAB_TOKEN` en GitHub (con `write_repository`) y `GH_TOKEN` en GitLab (con `repo`).

Comprobar la sincronización:

```bash
bash scripts/verify_mirror.sh
```

Repositorios: [GitHub](https://github.com/BENDER35/ftp-lab) · [GitLab](https://gitlab.com/BENDER_5000/ftp-lab)

**Configuración actual:** los secretos `GITLAB_TOKEN` (GitHub Actions) y `GH_TOKEN` (GitLab CI) se crearon con los tokens OAuth de las cuentas que desplegaron el proyecto. Para un uso prolongado, sustitúyelos por tokens de un **usuario bot dedicado** con los permisos mínimos (`write_repository` en GitLab y `repo` en GitHub) y limpia los tokens personales.

## Release

- **v1.0.0** — [GitHub](https://github.com/BENDER35/ftp-lab/releases/tag/v1.0.0) · [GitLab](https://gitlab.com/BENDER_5000/ftp-lab/-/releases/v1.0.0). Ambos incluyen el ZIP `ftp-lab-v1.0.0.zip`.

## Licencia

[MIT](LICENSE). Uso didáctico y autorizado exclusivamente.

## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`ftp_lab.py`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/ftp-lab.cmd` / `windows/ftp-lab.ps1` | `powershell -ExecutionPolicy Bypass -File windows\ftp-lab.ps1 --list` · `windows\ftp-lab.cmd` |
| Android (APK) | `android/ftp-lab.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/ftp-lab.sh` | `bash termux/ftp-lab.sh --install` · `bash termux/ftp-lab.sh --list` · `bash termux/ftp-lab.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/ftp-lab · GitLab: https://gitlab.com/BENDER_5000/ftp-lab
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
