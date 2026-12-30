export default {
  extends: ["@commitlint/config-conventional"],
  ignores: [(message) => /^chore\(deps\): (bump|update) /i.test(message)],
};
