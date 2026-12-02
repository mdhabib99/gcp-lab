# Infrastructure as Code with Terraform — Google Cloud

This folder contains the Terraform configuration for the Google Skills lab **Infrastructure as Code with Terraform**.

> This is a source-code repository. You do not need a GCP account to read, edit, or store these files. A GCP project with billing and the required permissions is needed only when you authenticate and run `terraform plan` / `terraform apply` against Google Cloud.

## Files

| File | Purpose |
|---|---|
| `versions.tf` | Terraform and Google provider requirements |
| `provider.tf` | Google Cloud provider configuration |
| `variables.tf` | Project, region, zone, instance name and machine type inputs |
| `main.tf` | Compute Engine VM resource |
| `outputs.tf` | VM name and external IP output |
| `terraform.tfvars.example` | Safe example of the required input values |
| `.gitignore` | Excludes state, local variables and credentials |

## Lab workflow

1. Install Terraform and Google Cloud CLI on a workstation.
2. Authenticate to a GCP project using Application Default Credentials (ADC).
3. Copy `terraform.tfvars.example` to `terraform.tfvars` and set your own project ID.
4. Run:

   ```bash
   terraform init
   terraform fmt -check
   terraform validate
   terraform plan
   terraform apply
   ```

5. To practice an in-place update, change `machine_type` in `terraform.tfvars` from `e2-micro` to `e2-medium`, then run `terraform plan` and `terraform apply`. The resource allows Terraform to stop the instance for this update.
6. Remove the lab resource when finished:

   ```bash
   terraform destroy
   ```

## Learning notes

- A Compute Engine instance must include at least one `network_interface` block. The original exercise first omits this block to demonstrate the validation error, then adds it.
- The example uses the project's existing `default` VPC network and an ephemeral external IP. The network must exist and the project must have the Compute Engine API enabled.
- Changing a machine type can stop and restart the VM.
- The selected zone must offer the requested machine type.

## Security

- Never commit `terraform.tfvars`, service-account keys, ADC files, tokens, passwords, or other credentials.
- Terraform state files can contain sensitive values. They are excluded by `.gitignore`.
- Keep `.terraform.lock.hcl` under version control after running `terraform init` so provider selections remain reproducible.
- Review estimated costs before applying resources. Destroy the resources when the lab is complete.

## Source

Google Skills — [Infrastructure as Code with Terraform](https://www.skills.google/catalog_lab/4981).

This repository stores reusable learning configuration; it does not contain Google Skills temporary credentials or a temporary lab project ID.
