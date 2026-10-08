#!/usr/bin/env node
// Delete ONE folder, by name, from every student folder.
// Run it from the root folder (the one containing Teacher and all the student folders).
//
// Usage:
//   node delete-from-students.js <name>           dry run: shows what WOULD be deleted, changes nothing
//   node delete-from-students.js <name> --go      actually delete
//
// <name> is a folder name, e.g.  concepts_student
// Every folder with exactly that name, anywhere inside a student's folder, is deleted
// with everything in it. The Teacher folder is never touched.

const fs = require("fs");
const path = require("path");

// ---- settings ----
const ROOT = ".";                                   // root folder, relative to where you run this
const TEACHER = "Teacher";                          // the one folder to skip
// ------------------

const args = process.argv.slice(2);
const go = args.includes("--go");
const name = args.find((a) => !a.startsWith("--"));

if (!fs.existsSync(path.join(ROOT, TEACHER))) {
  console.error(`Can't find "${TEACHER}". Run this from the root folder that contains "${TEACHER}".`);
  process.exit(1);
}

if (!name) {
  console.error("Tell me which folder to delete, e.g.\n  node delete-from-students.js concepts_student");
  process.exit(1);
}
if (name.includes("/") || name.includes("\\") || name === "." || name === ".." || name.trim() === "") {
  console.error(`Give just a folder name, not a path: "${name}"`);
  process.exit(1);
}

const students = fs.readdirSync(ROOT)
  .filter((d) => d !== TEACHER && !d.startsWith(".") && isDir(path.join(ROOT, d)))
  .sort();

console.log(go ? `DELETING every folder called "${name}"` : `DRY RUN (nothing will change) - add --go to delete every folder called "${name}"`);
console.log(`In ${students.length} student folders\n`);

let deleted = 0, without = 0, failed = 0;
for (const student of students) {
  const found = findFolders(path.join(ROOT, student), name);
  if (found.length === 0) {
    console.log(`  none   ${student}`);
    without++;
    continue;
  }
  for (const folder of found) {
    const files = countFiles(folder);
    if (!go) {
      console.log(`  would delete -> ${folder}  (${files} files)`);
      deleted++;
      continue;
    }
    try {
      fs.rmSync(folder, { recursive: true, force: true });
      console.log(`  deleted ${folder}  (${files} files)`);
      deleted++;
    } catch (e) {
      console.log(`  FAILED ${folder}: ${e.message}`);
      failed++;
    }
  }
}
console.log(`\n${go ? "Deleted" : "Would delete"}: ${deleted}   Students without it: ${without}   Failed: ${failed}`);

// Every folder called `wanted` under `dir`. Doesn't look inside a match, and doesn't follow links.
function findFolders(dir, wanted) {
  const out = [];
  let entries;
  try { entries = fs.readdirSync(dir, { withFileTypes: true }); } catch { return out; }
  for (const e of entries) {
    if (!e.isDirectory()) continue;
    const full = path.join(dir, e.name);
    if (e.name === wanted) out.push(full);
    else out.push(...findFolders(full, wanted));
  }
  return out;
}

function countFiles(dir) {
  let n = 0;
  let entries;
  try { entries = fs.readdirSync(dir, { withFileTypes: true }); } catch { return n; }
  for (const e of entries) {
    if (e.isDirectory()) n += countFiles(path.join(dir, e.name));
    else n++;
  }
  return n;
}

function isDir(p) {
  try { return fs.statSync(p).isDirectory(); } catch { return false; }
}
