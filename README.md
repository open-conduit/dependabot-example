# Dependabot, with an agent

A tiny TypeScript app whose dependencies are out of date on purpose, and the Terraform for an [Open Conduit](https://openconduit.net) agent that looks after the pull requests Dependabot opens about it.

It goes with [Dealing with Dependabot hell using Open Conduit](https://alexyoung.info/thoughts/dealing-with-dependabot-hell/), and has a tag for each step:

| Tag | What it adds |
| --- | --- |
| [`step-0`](../../tree/step-0) | Quieter Dependabot, and commit messages that pass commitlint. No agent |
| [`step-1`](../../tree/step-1) | An agent that approves what's fine |
| [`step-2`](../../tree/step-2) | It fixes what isn't, or asks a person |
| [`step-3`](../../tree/step-3) | It merges |

`git diff step-1 step-2` shows what each one changes.

## The upgrades

| Upgrade | What happens |
| --- | --- |
| `semver` and `yaml`, minor versions | Nothing breaks |
| `zod` 3 to 4 | `z.record` needs its key type, so it doesn't compile until a line changes |
| `typescript` 5 to 7 | It can't be installed: `openapi-typescript` accepts only TypeScript 5 |

## Use it on your own repository

You need Terraform 1.11 or later, an [Open Conduit Cloud](https://openconduit.net) account, and a Claude plan or an Anthropic API key.

```sh
export OC_API_TOKEN=occ_…             # Settings, API credentials: an Admin one, for every workspace
export TF_VAR_claude_token=sk-ant-…   # from `claude setup-token`, or an API key

cd terraform
terraform init
terraform apply -var workspace=Acme -var repository=acme/web
```

`workspace` is the name of the one you got when you signed up. The first apply stops with a link to install the GitHub App. Follow it, then apply again.

[`terraform/upgrades.md`](terraform/upgrades.md) is what the agent is told. Change it to suit you, and apply.

From `step-2`, import [`.github/ruleset.json`](.github/ruleset.json) under your repository's **Settings**, **Rules**, **Rulesets**. Put the names of your own checks in it first.

[MIT licensed](LICENSE).

Made by [Intellicution](https://intellicution.com/).
