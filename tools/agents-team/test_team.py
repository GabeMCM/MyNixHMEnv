"""Testes locais sem acesso à configuração pessoal ou à rede."""
from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import subprocess
import tempfile
import tomllib
import yaml

base = Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as tmp:
    home = Path(tmp)
    repo = home / "projeto de teste"
    repo.mkdir()

    def run(*args, ok=True):
        proc = subprocess.run(["bash", base / "install.sh", *args], cwd=repo,
                              env={**os.environ, "HOME": tmp}, capture_output=True, text=True)
        assert (proc.returncode == 0) == ok, (args, proc.stdout, proc.stderr)
        return proc.stdout

    run("--all", ".")
    run("--check")
    for source in (base / "agents").glob("*.md"):
        name = source.stem
        cfg = tomllib.loads((home / f".codex/agents/{name}.toml").read_text())
        assert cfg["name"] == name
        for dest in [".claude", ".gemini", ".gemini/config"]:
            profile = yaml.safe_load((home / dest / "agents" / source.name).read_text().split("---", 2)[1])
            assert profile["name"] == name
            for ref in profile.get("skills", []):
                assert (home / ".agents/skills" / ref / "SKILL.md").exists()
        if name in ("translator", "code-reviewer"):
            assert cfg["sandbox_mode"] == "read-only"
    assert len(list((repo / "docs").glob("*.md"))) == 8
    local = repo / "AGENTS.md"
    local.write_text("Regras locais")
    index = repo / "docs/ROADMAP.md"
    index.write_text("Plano local")
    run("--project", ".")
    assert local.read_text() == "Regras locais"
    run("--upgrade", ".")
    run("--upgrade", ".")
    assert local.read_text().startswith("Regras locais") and local.read_text().count("<!-- agents-team:v3 -->") == 1
    assert index.read_text() == "Plano local"
    with ThreadPoolExecutor(4) as pool:
        paths = list(pool.map(lambda i: Path(run("--task", str(i)).strip()), range(8)))
    assert len(set(paths)) == 8 and all(p.exists() for p in paths)
    task = paths[0]
    run("--release-check", task, "--revision", "r1", ok=False)
    record = yaml.safe_load(task.read_text().split("---", 2)[1])
    gate = record["release"]
    gate.update(revision="r1", blocked=False, rollback="versão anterior",
                stop_condition="erros acima da meta", authorization="decisão simulada")
    for role in ("qa", "review"):
        gate[role].update(revision="r1", status="APPROVED", responsible=role, evidence="simulação")
    task.write_text("---\n" + yaml.safe_dump(record) + "---\n")
    run("--release-check", task, "--revision", "r1")
    run("--release-check", task, "--revision", "r2", ok=False)
    custom = home / ".claude/agents/translator.md"
    custom.write_text("personalizado")
    run("--global", ok=False)
    assert custom.read_text() == "personalizado"
    print("Testes da equipe concluídos.")
