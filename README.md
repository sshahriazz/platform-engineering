# Platform Engineering Demo

This repository contains the Infrastructure as Code (IaC) and GitOps configuration for a platform engineering demo.

## Structure

*   `infra/`: OpenTofu/Terraform configuration for provisioning the Kubernetes cluster ("Hardware").
*   `kubernetes/`: Argo CD configuration and Helm charts ("Software").
    *   `apps/`: Application of Applications pattern.
    *   `infrastructure/`: Helm chart values and manifests for platform services.
