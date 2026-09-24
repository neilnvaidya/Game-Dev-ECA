#!/usr/bin/env node
// Copy ONE chosen folder from Teacher/Game Dev ECA into every student folder.
// Run it from the root folder (the one containing Teacher and all the student folders).
//
// Usage:
//   node copy-to-students.js <folder>                    dry run: shows what WOULD be copied, changes nothing
//   node copy-to-students.js <folder> --go               actually copy
//   node copy-to-students.js <folder> --go --overwrite   replace it for students who already have it
//   node copy-to-students.js --list                      show folders you can pick from
//
// <folder> is relative to the repo, e.g.  04_catcher/catcher_student_s5
// It lands in each student folder as     <student>/catcher_student_s5

const fs = require("fs");
const path = require("path");

// ---- settings ----
const ROOT = ".";                                   // root folder, relative to where you run this
const TEACHER = "Teacher";                          // the one folder to skip
const REPO = path.join(ROOT, TEACHER, "Game Dev ECA");
// ------------------

const args = process.argv.slice(2);
const go = args.includes("--go");
const overwrite = args.includes("--overwrite");
const folder = args.find((a) => !a.startsWith("--"));

if (!fs.existsSync(REPO)) {
  console.error(`Can't find "${REPO}". Run this from the root folder that contains "${TEACHER}".`);
  process.exit(1);
}

if (args.includes("--list")) {
  for (const top of fs.readdirSync(REPO).filter((d) => isDir(path.join(REPO, d)) && !d.startsWith(".")).sort()) {
    console.log(top);
    for (const sub of fs.readdirSync(path.join(REPO, top)).filter((d) => isDir(path.join(REPO, top, d)) && !d.startsWith(".")).sort())
      console.log(`  ${top}/${sub}`);
  }
  process.exit(0);
}

if (!folder) {
  console.error("Tell me which folder to copy, e.g.\n  node copy-to-students.js 04_catcher/catcher_student_s5\nor see options with --list");
  process.exit(1);
}

const src = path.join(REPO, folder);
if (!path.resolve(src).startsWith(path.resolve(REPO) + path.sep) || !isDir(src)) {
  console.error(`Not a folder inside the repo: ${src}`);
  process.exit(1);
}
const name = path.basename(src);

const students = fs.readdirSync(ROOT)
  .filter((d) => d !== TEACHER && !d.startsWith(".") && isDir(path.join(ROOT, d)))
  .sort();

console.log(go ? `COPYING: ${src}` : `DRY RUN (nothing will change) - add --go to copy: ${src}`);
console.log(`To ${students.length} student folders\n`);

let copied = 0, skipped = 0, failed = 0;
for (const student of students) {
  const dest = path.join(ROOT, student, name);
  if (fs.existsSync(dest) && !overwrite) {
    console.log(`  skip   ${student}  (already has ${name} - use --overwrite to replace)`);
    skipped++;
    continue;
  }
  if (!go) {
    console.log(`  would copy -> ${dest}`);
    copied++;
    continue;
  }
  try {
    fs.rmSync(dest, { recursive: true, force: true });
    fs.cpSync(src, dest, { recursive: true, filter: (p) => path.basename(p) !== ".DS_Store" });
    console.log(`  ok     ${student}`);
    copied++;
  } catch (e) {
    console.log(`  FAILED ${student}: ${e.message}`);
    failed++;
  }
}
console.log(`\n${go ? "Copied" : "Would copy"}: ${copied}   Skipped: ${skipped}   Failed: ${failed}`);

function isDir(p) {
  try { return fs.statSync(p).isDirectory(); } catch { return false; }
}
