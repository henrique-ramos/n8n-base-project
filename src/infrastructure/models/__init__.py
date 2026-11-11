import pkgutil
from pathlib import Path


def load_all_models() -> None:
    package_dir = Path(__file__).resolve().parent
    print(f"Buscando models em: {package_dir}")

    modules = pkgutil.walk_packages(
        path=[str(package_dir)],
        prefix="src.infrastructure.models.",
    )

    for module in modules:
        print(f"Importando model dinamicamente: {module.name}")
        __import__(module.name)
