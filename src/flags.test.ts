import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { test } from "node:test";
import { flagsFor, loadFlags } from "./flags.ts";

const flags = loadFlags(readFileSync("flags.yaml", "utf8"));

test("turns on the features whose range has the version", () => {
  assert.deepEqual(flagsFor(flags, "2.4.1").enabled, ["new-checkout", "dark-mode"]);
  assert.deepEqual(flagsFor(flags, "1.9.0").enabled, ["dark-mode"]);
});

test("refuses a range that isn't one", () => {
  assert.throws(() => loadFlags("new-checkout: soon"), /not a version range/);
});
