"""Inicialização aditiva e registro de tarefas do agents-team."""
from datetime import datetime, timezone
from pathlib import Path
import os
import tempfile
import uuid

ROOT = Path(__file__).resolve().parent
MARKER = b"<!-- agents-team:v3 -->"
AREAS = """product architecture decisions ui domains business-rules workflows
permissions database integrations api security testing operations technical-debt""".split()
STATES = "backlog active blocked completed".split()


def create(path, data):
    try:
        with path.open("xb") as out:
            out.write(data)
    except FileExistsError:
        return False
    return True


def indexes(project):
    docs = project / "docs"
    def links(paths):
        return "\n".join(f"- [{p.name}](<{os.path.relpath(p, docs)}>)" for p in sorted(paths)
                         if not p.name.startswith(".") and not p.is_symlink())

    components = [p for d in ("src", "apps", "packages") for p in (project / d).glob("*")
                  if p.is_dir() or p.name == "main.ts"]
    components += [p for p in project.glob("*.py") if p.is_file()]
    references = links(p for p in project.glob("*.md")
                       if p.name not in ("AGENTS.md", "CLAUDE.md", "GEMINI.md"))
    areas = links(docs / area for area in AREAS)
    tasks = "\n".join(f"### {s}\n\n" + (links((project / ".tasks" / s).glob("*.md")) or "Sem registros na inicialização.")
                      for s in STATES)
    tables = {
        "MODULES": ("Módulos", "Componente | Responsabilidade | Dados sob sua guarda | Equipe", links(components)),
        "DEPENDENCIES": ("Dependências", "Origem | Destino | Contrato e versão | Falha e recuperação", links((docs / "architecture").glob("*.md"))),
        "GLOSSARY": ("Glossário", "Termo | Área | Significado | Exemplo e fonte", ""),
        "BUSINESS_RULES": ("Regras de negócio", "ID | Regra e exceção | Aprovação | Teste", links((docs / "product").glob("*.md"))),
        "PERMISSIONS_MATRIX": ("Permissões", "Empresa e perfil | Recurso e estado | Ação | Decisão | Teste no servidor", ""),
        "ROADMAP": ("Planejamento", "Resultado esperado | Prioridade | Dependências | Critério de entrega", links((project / ".tasks/backlog").glob("*.md"))),
    }
    yield "SYSTEM_OVERVIEW", f"""# {project.name}

Consulte [o estado atual](CURRENT_STATE.md), [os módulos](MODULES.md), [as dependências](DEPENDENCIES.md) e [o planejamento](ROADMAP.md).
Confirme os termos no [glossário](GLOSSARY.md), as [regras](BUSINESS_RULES.md) e as [permissões](PERMISSIONS_MATRIX.md).

## Referências locais

{references}

## Áreas de documentação

{areas}
"""
    yield "CURRENT_STATE", f"""# Continuidade de {project.name}

Confira os arquivos em [tarefas](../.tasks/) antes de retomar. A lista abaixo registra a inicialização. Mantenha o resumo atualizado a cada etapa, com data, revisão, evidência, decisão pendente e próximo responsável.

{tasks}
"""
    for name, (title, fields, sources) in tables.items():
        lines = f"# {title}\n\n| {fields} |\n|" + " --- |" * len(fields.split("|")) + "\n"
        if sources:
            lines += "\n## Referências encontradas na inicialização\n\n" + sources + "\n"
        yield name, lines


def initialize(project, upgrade=False):
    project = project.resolve()
    folders = [project / ".tasks" / s for s in STATES] + [project / "docs" / a for a in AREAS]
    protocol = project / "AGENTS.md"
    if any(p.is_symlink() for p in folders + [project / "docs", project / ".tasks", protocol]):
        raise SystemExit("Confira os links simbólicos do projeto antes da instalação.")
    for folder in folders:
        folder.mkdir(parents=True, exist_ok=True)
    template = (ROOT / "templates/AGENTS.md").read_bytes()
    if not create(protocol, template):
        original = protocol.read_bytes()
        if MARKER not in original:
            if upgrade:
                data = original + b"\n\n" + template[template.index(MARKER):]
                with tempfile.NamedTemporaryFile(dir=project, delete=False) as out:
                    temp = Path(out.name)
                    out.write(data)
                try:
                    temp.chmod(protocol.stat().st_mode & 0o777)
                    if original != protocol.read_bytes():
                        raise SystemExit("AGENTS.md mudou durante a atualização.")
                    temp.replace(protocol)
                finally:
                    temp.unlink(missing_ok=True)
            else:
                print("AGENTS.md preservado. Para acrescentar o protocolo use --upgrade.")
    create(project / "CLAUDE.md", b"@AGENTS.md\n")
    create(project / "GEMINI.md", b"@./AGENTS.md\n")
    added = sum(create(project / "docs" / (name + ".md"), text.encode()) for name, text in indexes(project))
    print(f"{project.name} · {added} índices criados")


def new_task(project, objective):
    active = project / ".tasks/active"
    if not objective.strip() or not active.is_dir() or active.is_symlink() or active.parent.is_symlink():
        raise SystemExit("Informe um objetivo na raiz de um projeto inicializado.")
    now = datetime.now(timezone.utc)
    ident = f"TASK-{now:%Y%m%d}-{uuid.uuid4().hex[:12]}"
    path = active / (ident + ".md")
    template = (ROOT / "templates/TASK.md").read_text()
    text = template.replace("{id}", ident).replace("{date}", now.isoformat()).replace("{objective}", objective.strip())
    if not create(path, text.encode()):
        raise SystemExit("Identificador já existente.")
    print(path)


def release_check(path, revision):
    """Verifica a consistência do registro. Nunca publica nem executa comandos."""
    import yaml
    if not revision or not revision.strip():
        raise SystemExit("Indique --revision com a versão exata do artefato.")
    parts = path.read_text().split("\n---\n", 1)
    if len(parts) != 2 or not parts[0].startswith("---\n"):
        raise SystemExit("Falta o cabeçalho YAML da tarefa.")
    record = yaml.safe_load(parts[0][4:])
    release = record.get("release") if isinstance(record, dict) else None
    if not isinstance(release, dict):
        raise SystemExit("Falta o registro release da tarefa.")
    errors = []
    for role in ("qa", "review"):
        result = release.get(role)
        if not isinstance(result, dict):
            errors.append(role)
            continue
        if result.get("revision") != revision or result.get("status") != "APPROVED":
            errors.append(f"{role} sem aprovação da revisão solicitada")
        for key in ("evidence", "responsible"):
            value = result.get(key)
            if not isinstance(value, str) or not value.strip():
                errors.append(f"{role}.{key}")
    for key in ("rollback", "stop_condition", "authorization"):
        value = release.get(key)
        if not isinstance(value, str) or not value.strip():
            errors.append(key)
    if release.get("revision") != revision or release.get("blocked") is not False:
        errors.append("versão divergente ou impedimentos pendentes")
    if errors:
        raise SystemExit("Registro incompleto · " + ", ".join(errors))
    print("Registro consistente. Confira as evidências e a autorização real antes de publicar.")
