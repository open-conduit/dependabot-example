terraform {
  required_version = ">= 1.11"
  required_providers {
    openconduit = {
      source  = "open-conduit/openconduit"
      version = "~> 0.4"
    }
  }
}

provider "openconduit" {} # reads OC_API_TOKEN

variable "workspace" {
  description = "Your workspace's name. The one you got at sign-up is taken over."
  type        = string
}

variable "repository" {
  description = "The repository Dependabot is busy in, as owner/name."
  type        = string
}

variable "claude_token" {
  description = "From claude setup-token, or an Anthropic API key. Terraform doesn't keep it."
  type        = string
  sensitive   = true
  ephemeral   = true
}

resource "openconduit_workspace" "main" {
  name = var.workspace
}

resource "openconduit_claude_code" "main" {
  workspace_id = openconduit_workspace.main.id
  token_wo     = var.claude_token
}

resource "openconduit_github_repository" "app" {
  workspace_id = openconduit_workspace.main.id
  repository   = var.repository
}

resource "openconduit_scope" "upgrades" {
  workspace_id = openconduit_workspace.main.id
  scope_id     = "upgrades"
  name         = "Upgrades"

  agents = {
    upgrader = {
      repository   = openconduit_github_repository.app.repository
      instructions = file("${path.module}/upgrades.md")
      may          = ["review", "comment", "push", "ask_people", "merge"]
    }
  }

  triggers = [
    { agent = "upgrader", pull_requests = { authors = ["dependabot[bot]"] } },
  ]

  budgets = [{ max = 20, period = "week" }]
}
