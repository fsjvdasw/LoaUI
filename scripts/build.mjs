import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, "..");
const srcRoot = path.join(root, "src");
const entry = path.join(srcRoot, "init.luau");
const distDir = path.join(root, "dist");

const requireCall = /require\(\s*(["'])([^"']+)\1\s*\)/g;
const commentLine = /^\s*--/;

const records = new Map();
const emitted = new Set();
const chunks = [];
let counter = 0;

function resolveModule(fromFile, request) {
  const base = path.resolve(path.dirname(fromFile), request);
  const candidates = [base, base + ".luau", base + ".lua", path.join(base, "init.luau")];
  for (const candidate of candidates) {
    if (fs.existsSync(candidate) && fs.statSync(candidate).isFile()) {
      return candidate;
    }
  }
  throw new Error(`Cannot resolve "${request}" in ${path.relative(root, fromFile)}`);
}

function collect(file) {
  const absolute = path.resolve(file);
  if (records.has(absolute)) {
    return records.get(absolute);
  }
  const record = {
    id: ++counter,
    file: absolute,
    source: fs.readFileSync(absolute, "utf8"),
    done: false,
  };
  records.set(absolute, record);

  const lines = record.source.split("\n");
  for (let index = 0; index < lines.length; index += 1) {
    if (commentLine.test(lines[index])) {
      throw new Error(`Comment found in ${path.relative(root, absolute)}:${index + 1}`);
    }
  }

  for (const match of record.source.matchAll(requireCall)) {
    const request = match[2];
    if (!request.startsWith(".")) {
      continue;
    }
    const target = resolveModule(absolute, request);
    const dependency = records.get(target);
    if (dependency && !dependency.done) {
      throw new Error(`Circular require between ${path.relative(root, absolute)} and ${path.relative(root, target)}`);
    }
    collect(target);
  }

  record.done = true;
  return record;
}

function replaceRequires(record) {
  return record.source.replace(requireCall, (full, quote, request) => {
    if (!request.startsWith(".")) {
      return full;
    }
    const dependency = records.get(resolveModule(record.file, request));
    return `__m${dependency.id}`;
  });
}

function emit(record) {
  if (emitted.has(record.file)) {
    return;
  }
  emitted.add(record.file);
  for (const match of record.source.matchAll(requireCall)) {
    const request = match[2];
    if (!request.startsWith(".")) {
      continue;
    }
    emit(records.get(resolveModule(record.file, request)));
  }
  const code = replaceRequires(record);
  if (record.file === path.resolve(entry)) {
    chunks.push(code);
  } else {
    chunks.push(`local __m${record.id} = (function()\n${code}\nend)()`);
  }
}

function runDarklua(args) {
  const executable = process.platform === "win32" ? "darklua.exe" : "darklua";
  const result = spawnSync(executable, args, { cwd: root, encoding: "utf8" });
  if (result.error) {
    const fallback = spawnSync("darklua", args, { cwd: root, encoding: "utf8", shell: true });
    if (fallback.status !== 0) {
      console.error(fallback.stdout || "", fallback.stderr || "");
      process.exit(1);
    }
    return;
  }
  if (result.status !== 0) {
    console.error(result.stdout || "", result.stderr || "");
    process.exit(1);
  }
}

collect(entry);
emit(records.get(path.resolve(entry)));

fs.mkdirSync(distDir, { recursive: true });
const bundle = chunks.join("\n") + "\n";
const debugFile = path.join(distDir, "Liquid.debug.luau");
const minifiedFile = path.join(distDir, "Liquid.luau");

fs.writeFileSync(debugFile, bundle);
runDarklua(["process", debugFile, minifiedFile, "--config", ".darklua.json", "--format", "dense"]);

const debugSize = fs.statSync(debugFile).size;
const minifiedSize = fs.statSync(minifiedFile).size;
const modules = records.size;

console.log(`bundled ${modules} modules`);
console.log(`dist/Liquid.debug.luau  ${(debugSize / 1024).toFixed(1)} KiB`);
console.log(`dist/Liquid.luau        ${(minifiedSize / 1024).toFixed(1)} KiB`);
