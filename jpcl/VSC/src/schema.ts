// src/schema.ts
import { readFileSync, realpathSync, statSync } from "node:fs";
import { dirname, isAbsolute, relative, resolve, sep } from "node:path";
import { JPSchemaError } from "jpcl-lang/core";

export function resolveSchema(
  file: string,
  root: string | undefined,
  reference: string,
  openText: (path: string) => string | undefined,
): string {
  if (!root || isAbsolute(reference) || !reference.endsWith(".jp")) {
    throw new JPSchemaError("Use a relative .jp schema in a trusted local workspace.");
  }
  try {
    const path = realpathSync(resolve(dirname(file), reference));
    const local = relative(realpathSync(root), path);
    if (isAbsolute(local) || local === ".." || local.startsWith(".." + sep)) {
      throw new JPSchemaError("Schema outside workspace.");
    }
    const stat = statSync(path);
    if (!stat.isFile() || stat.size > 2 ** 22) {
      throw new JPSchemaError("Expected a schema file up to 4 MiB.");
    }
    return openText(path) ?? new TextDecoder("utf-8", { fatal: true }).decode(readFileSync(path));
  } catch (error) {
    if (error instanceof JPSchemaError) throw error;
    throw new JPSchemaError("Cannot read schema " + reference);
  }
}
