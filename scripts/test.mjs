import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, "..");
const bundleName = process.env.LIQUID_BUNDLE === "min" ? "Liquid.luau" : "Liquid.debug.luau";
const stub = fs.readFileSync(path.join(root, "tests", "stub.luau"), "utf8");
const bundle = fs.readFileSync(path.join(root, "dist", bundleName), "utf8");
const driver = fs.readFileSync(path.join(root, "tests", "smoke.luau"), "utf8");

const source = `${stub}\nlocal Liquid = (function()\n${bundle}\nend)()\n${driver}`;
const target = path.join(os.tmpdir(), `liquid-smoke-${Date.now()}.luau`);
fs.writeFileSync(target, source);

const executable = process.env.LUAU_BIN || path.join("D:", "LuauProjects", "Tools", "luau.exe");
const result = spawnSync(executable, [target], { encoding: "utf8" });
process.stdout.write(result.stdout || "");
process.stderr.write(result.stderr || "");
fs.unlinkSync(target);
if (result.status !== 0) {
  process.exit(result.status || 1);
}
console.log(`bundle checked: ${bundleName}`);
