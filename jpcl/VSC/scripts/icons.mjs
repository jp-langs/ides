// scripts/icons.mjs
import { copyFileSync, mkdirSync } from "node:fs";

mkdirSync("images", { recursive: true });
for (const icon of ["icon.png", "jpcl-file-light.svg", "jpcl-file-dark.svg"]) {
  copyFileSync("../../images/" + icon, "images/" + icon);
}
