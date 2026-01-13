terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

resource "github_repository" "this" {
  name        = "terraform_test"
  description = "Repository created via Terraform"
  visibility  = "public"
}

resource "github_branch_default" "this" {
  repository  = github_repository.this.name
  branch      = "main"
}

resource "github_branch_protection" "this" {
  repository_id    = github_repository.this.node_id

  pattern          = "main"
  enforce_admins   = true
  allows_deletions = false

  required_pull_request_reviews {
    required_approving_review_count = 1
  }

  required_status_checks {
    strict   = true
    contexts = ["ci/gitlab/gitlab.adsw.io"]
  }
}
