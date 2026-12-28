// test/schema.test.ts
import { expect, test } from "bun:test";
import { loads } from "jpcl-lang/core";
import { mkdtempSync, rmSync, symlinkSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { resolveSchema } from "../src/schema";

test("trusted schema resolution uses unsaved text and rejects escaping links", () => {
  const root = mkdtempSync(join(tmpdir(), "jpcl-vsc-"));
  const file = join(root, "data.jp");
  try {
    writeFileSync(join(root, "schema.jp"), "port: string");
    const options = {
      resolveSchema: (path: string) => resolveSchema(file, root, path, () => "port: integer"),
    };
    expect(loads("~schema: ./schema.jp\nport: 80", options)).toEqual({ port: 80 });
    expect(() => resolveSchema(file, undefined, "schema.jp", () => undefined)).toThrow("trusted");
    symlinkSync(process.execPath, join(root, "escape.jp"));
    expect(() => options.resolveSchema("escape.jp")).toThrow("outside workspace");
  } finally {
    rmSync(root, { recursive: true });
  }
});
