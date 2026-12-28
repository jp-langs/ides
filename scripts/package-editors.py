# scripts/package-editors.py
import json
import plistlib
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

root = Path(__file__).resolve().parents[1]
plugins = root / "jpcl"
output = root / "artifacts"
output.mkdir(exist_ok=True)

with ZipFile(output / "jpcl-vim.zip", "w", ZIP_DEFLATED) as archive:
    for folder in ("ftdetect", "ftplugin", "syntax"):
        path = Path(folder) / "jpcl.vim"
        archive.write(plugins / "Vim" / path, path)
    archive.write(plugins / "Vim/lsp/jpcl.lua", "lsp/jpcl.lua")
    archive.write(plugins / "VSC/LICENSE", "LICENSE")

# Sublime Text reads TextMate grammars in XML plist format.
source = plugins / "VSC/syntaxes/jpcl.tmLanguage.json"
grammar = json.loads(source.read_text(encoding="utf-8"))
grammar.pop("$schema", None)
preferences = plugins / "Sublime/JPCL.tmPreferences"
package = output / "JPCL.sublime-package"
with ZipFile(package, "w", ZIP_DEFLATED) as archive:
    archive.writestr("JPCL.tmLanguage", plistlib.dumps(grammar))
    archive.write(preferences, preferences.name)
    archive.write(plugins / "VSC/LICENSE", "LICENSE")

with ZipFile(package) as archive:
    syntax = plistlib.loads(archive.read("JPCL.tmLanguage"))
    settings = plistlib.loads(archive.read(preferences.name))
    assert syntax == grammar
    assert syntax["scopeName"] == settings["scope"] == "source.jpcl"
    assert "jp" in syntax["fileTypes"]
