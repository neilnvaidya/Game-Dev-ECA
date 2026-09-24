#!/usr/bin/env node
// Copy ONE chosen folder from the Teacher's repo on the server into every student's home folder.
//
// Usage (run on your laptop):
//   node copy-to-students.js <folder>              dry run: shows what WOULD be copied, changes nothing
//   node copy-to-students.js <folder> --go         actually copy
//   node copy-to-students.js <folder> --go --overwrite   replace it for students who already have it
//   node copy-to-students.js --list                show folders you can pick from
//
// <folder> is relative to the repo, e.g.  04_catcher/catcher_student_s5
// It lands in each student's home as    /home/<student>/catcher_student_s5

// ---- settings: change these to match your server ----
const SERVER = process.env.ECA_SERVER || "CHANGE_ME";   // ssh host, e.g. "teacher@192.168.1.50" or an alias from ~/.ssh/config
const HOME_ROOT = "/home";                               // where all the account folders live
const TEACHER = "Teacher";                               // the one account to skip
const REPO = `${HOME_ROOT}/${TEACHER}/Game Dev ECA`;
const SKIP = [TEACHER, "lost+found"];                    // never copy into these
// -----------------------------------------------------

const { spawnSync } = require("child_process");

const args = process.argv.slice(2);
const go = args.includes("--go");
const overwrite = args.includes("--overwrite");
const list = args.includes("--list");
const folder = args.find((a) => !a.startsWith("--"));

if (SERVER === "CHANGE_ME") {
  console.error('Set SERVER at the top of this file (or run with ECA_SERVER=user@host).');
  process.exit(1);
}
if (!list && !folder) {
  console.error("Tell me which folder to copy, e.g.\n  node copy-to-students.js 04_catcher/catcher_student_s5\nor see options with --list");
  process.exit(1);
}
if (folder && (folder.includes("..") || folder.startsWith("/"))) {
  console.error("Folder must be a path inside the repo (no '..' or leading '/').");
  process.exit(1);
}

// Single-quote a value for bash.
const q = (s) => `'${String(s).replace(/'/g, `'\\''`)}'`;

let script;
if (list) {
  script = `cd ${q(REPO)} && find . -mindepth 1 -maxdepth 2 -type d -not -path '*/.*' | sed 's|^\\./||' | sort`;
} else {
  const clean = folder.replace(/\/+$/, "");
  const name = clean.split("/").pop();
  script = `
set -u
SRC=${q(REPO + "/" + clean)}
NAME=${q(name)}
GO=${go ? 1 : 0}
OVERWRITE=${overwrite ? 1 : 0}
SKIP=" ${SKIP.join(" ")} "

if [ ! -d "$SRC" ]; then echo "Not found on server: $SRC"; exit 1; fi
[ "$GO" = 1 ] && echo "COPYING: $SRC" || echo "DRY RUN (nothing will change) - add --go to copy: $SRC"
echo

done=0; skipped=0; failed=0
for dir in ${q(HOME_ROOT)}/*/; do
  user=$(basename "$dir")
  case "$SKIP" in *" $user "*) continue;; esac
  dest="$dir$NAME"

  if [ -e "$dest" ] && [ "$OVERWRITE" != 1 ]; then
    echo "  skip   $user  (already has $NAME - use --overwrite to replace)"; skipped=$((skipped+1)); continue
  fi
  if [ "$GO" != 1 ]; then
    echo "  would copy -> $dest"; done=$((done+1)); continue
  fi

  rm -rf "$dest"
  if cp -R "$SRC" "$dest" && find "$dest" -name .DS_Store -delete && \
     { ! id "$user" >/dev/null 2>&1 || chown -R "$user": "$dest"; }; then
    echo "  ok     $user"; done=$((done+1))
  else
    echo "  FAILED $user"; failed=$((failed+1))
  fi
done
echo
echo "Done: $done   Skipped: $skipped   Failed: $failed"
`;
}

// Send the script over ssh and run it with sudo (needed to write into other people's home folders).
// sudo will ask for your server password once.
const b64 = Buffer.from(script).toString("base64");
const remote = list
  ? `echo ${b64} | base64 -d | bash`
  : `echo ${b64} | base64 -d > /tmp/eca_copy.sh && sudo bash /tmp/eca_copy.sh; rm -f /tmp/eca_copy.sh`;

const r = spawnSync("ssh", ["-t", SERVER, remote], { stdio: "inherit" });
process.exit(r.status ?? 1);
