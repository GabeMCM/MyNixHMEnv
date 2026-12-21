#!/usr/bin/env bash
set -euo pipefail
source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec python3 -B - "$source_dir" "$@" <<'PY'
import argparse
import json
import re
import sys
import tomllib
from pathlib import Path

root = Path(sys.argv[1])
parser = argparse.ArgumentParser(prog="agents-team")
mode = parser.add_mutually_exclusive_group(required=True)
mode.add_argument("--global", dest="glob", action="store_true", help="Instala os perfis e skills do usuário")
mode.add_argument("--check", action="store_true", help="Confere os perfis instalados sem gravar arquivos")
mode.add_argument("--upgrade", type=Path, help="Acrescenta o protocolo v3 preservando as instruções locais")
mode.add_argument("--task", help="Registra uma nova tarefa na pasta atual")
mode.add_argument("--project", type=Path, help="Inicializa um projeto existente")
mode.add_argument("--all", type=Path, help="Instala os perfis e inicializa o projeto")
mode.add_argument("--release-check", type=Path, help="Confere o registro de publicação sem executar deploy")
parser.add_argument("--revision", help="Versão ou hash exato para --release-check")
args = parser.parse_args(sys.argv[2:])
if args.revision and not args.release_check:
    parser.error("--revision exige --release-check")
project = args.project or args.all or args.upgrade
if project and not project.is_dir():
    parser.error(f"Diretório inexistente: {project}")

def generate():
    import yaml

    def load(path, expected):
        header, body = path.read_text(encoding="utf8").removeprefix("---\n").split("\n---\n", 1)
        meta = yaml.safe_load(header)
        if meta["name"] != expected or not re.fullmatch("[a-z0-9-]+", expected):
            parser.error(f"Nome inválido em {path}")
        if not meta["description"] or not body.strip():
            parser.error(f"Descrição ou instruções ausentes em {path}")
        return meta, body.strip()

    files = {}
    skills = {}
    for folder in sorted((root / "skills").iterdir()):
        if not folder.is_dir():
            continue
        skills[folder.name] = load(folder / "SKILL.md", folder.name)[1]
        for path in folder.rglob("*"):
            if path.is_file():
                for base in [".agents", ".claude", ".gemini/config"]:
                    files[Path(base) / path.relative_to(root)] = path.read_bytes()

    for path in sorted((root / "agents").glob("*.md")):
        name = path.stem
        meta, body = load(path, name)
        common = dict(name=name, description=meta["description"])
        refs = meta.get("skills", [])
        instructions = body + "".join(f"\n\n## Skill {s}\n{skills[s]}" for s in refs)
        tools = set(meta.get("tools", []))
        readonly = name in {"code-reviewer", "translator"} or "write_file" not in tools
        shell = not readonly and "run_command" in tools
        toml = dict(common, developer_instructions=instructions)
        if readonly:
            toml["sandbox_mode"] = "read-only"
        data = "".join(f"{k} = {json.dumps(v, ensure_ascii=False)}\n" for k,v in toml.items())
        if tomllib.loads(data) != toml:
            parser.error(f"TOML inválido para {name}")
        files[Path(f".codex/agents/{name}.toml")] = data.encode()

        claude = dict(common, skills=refs)
        gemini = dict(common, tools=["read_file", "grep_search", "list_directory", "glob"])
        claude["tools"] = "Read, Grep, Glob"
        if not readonly:
            claude["tools"] += ", Edit, Write"
            gemini["tools"] += ["write_file", "replace"]
        if shell:
            claude["tools"] += ", Bash"
            gemini["tools"].append("run_shell_command")
        for base, config, prompt in [(".claude", claude, body), (".gemini", gemini, instructions)]:
            header = yaml.safe_dump(config, allow_unicode=True, sort_keys=False)
            files[Path(base) / "agents" / path.name] = f"---\n{header}---\n\n{prompt}\n".encode()
        files[Path(".gemini/config/agents") / path.name] = path.read_bytes()
    return files

if args.glob or args.all or args.check:
    files = generate()
    home = Path.home()
    pending = {}
    for rel, content in files.items():
        dest = home / rel
        if dest.is_symlink() or dest.exists():
            if dest.is_file() and dest.read_bytes() == content:
                continue
            parser.error(f"Arquivo diferente preservado em {dest}. Se usa Home Manager, aplique pelo Nix.")
        pending[dest] = content
    if args.check and pending:
        parser.error("Arquivos ausentes ou não instalados em " + ", ".join(map(str, pending)))
    for dest, content in pending.items():
        dest.parent.mkdir(parents=True, exist_ok=True)
        with dest.open("xb") as out:
            out.write(content)
    print(f"Instalação global conferida. {len(pending)} arquivos criados.")

if project or args.task is not None or args.release_check:
    import runpy
    actions = runpy.run_path(str(root / "project.py"))
    if args.release_check:
        actions["release_check"](args.release_check, args.revision)
    elif project:
        actions["initialize"](project, upgrade=bool(args.upgrade))
    else:
        actions["new_task"](Path.cwd(), args.task)
PY
