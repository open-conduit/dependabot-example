import { satisfies, validRange } from "semver";
import { parse } from "yaml";
import { z } from "zod";
import type { components } from "./api.ts";

type Flags = components["schemas"]["Flags"];

const range = z.string().refine((r) => validRange(r) !== null, "not a version range");
const config = z.record(range);

export const loadFlags = (text: string) => config.parse(parse(text));

export const flagsFor = (flags: Record<string, string>, version: string): Flags => ({
  version,
  enabled: Object.keys(flags).filter((name) => satisfies(version, flags[name]!)),
});
