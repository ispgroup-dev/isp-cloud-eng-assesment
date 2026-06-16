# CI/CD, Terraform and DevSecOps Assessment

## Overview

This repository contains a deliberately insecure Azure deployment and Python web application.

The purpose of this assessment is to evaluate your ability to:

* Design and improve CI/CD pipelines
* Secure Infrastructure as Code (Terraform)
* Implement DevSecOps practices
* Apply Azure security best practices
* Improve application deployment processes

This exercise reflects a real-world environment where technical debt, security issues, and inconsistent deployment practices already exist.

---

# Scenario

Your organisation is standardising application deployment and infrastructure provisioning in Azure.

A development team has provided:

* A Python web application
* GitHub Actions pipelines 

An initial review has identified several concerns:

* Vulnerable dependencies
* Hardcoded secrets
* Weak infrastructure controls
* Missing deployment safeguards
* Incomplete security scanning
* Limited operational resilience

Your task is to review the repository and propose improvements.

---

# What Has Been Intentionally Included ?

The repository contains deliberate security and operational issues.

These may include:

* Vulnerable software dependencies
* Hardcoded credentials
* Secrets stored in Docker images
* Insecure Terraform configurations
* Missing CI/CD controls
* Incomplete deployment protections

Not all issues are documented.

Part of the assessment is identifying additional concerns beyond those explicitly mentioned.

---

# Application Overview

The application is a simple Flask-based web service.

Endpoints:

| Endpoint | Purpose             |
| -------- | ------------------- |
| /        | Health endpoint     |
| /version | Application version |
| /debug   | Diagnostic endpoint |

The application is containerised using Docker and deployed to Azure App Service.

---

# Infrastructure Overview

Terraform provisions:

* Resource Group
* Virtual Network
* App Service Plan
* Linux App Service
* Log Analytics Workspace
* Private Endpoint
* Private DNS
* VNet Integration (vnet-prod-spoke01)

The intended target architecture is:

```text
Client
   │
Private Network
   │
Private Endpoint
   │
Azure App Service
   │
VNet Integration
   │
Private Azure Resources
```

The application should not be publicly accessible.

---

# Candidate Tasks

## Task 1 – Implement an automated security review

Introduce a security review of the repository using Github actions.
Think about Bill of materials (BOM), Third party artifacts (TPA).

Identify:

* Vulnerabilities
* Misconfigurations
* Security risks
* Operational risks

---

## Task 2 – Sensitive Information Handling

Requirements:

* Ensure that all sensitive information is handled with best practices.

What would you like to see in production vs. a developers local IDE?

---

## Task 3 – Terraform Review

Review the Terraform implementation.

Evaluate and Upgrade:

* Security
* Maintainability
* State management
* Network design
* Resource configuration

Recommend improvements, you don't have to complete them all!

Examples:

* Private networking
* RBAC
* Managed Identity
* Policy enforcement
* Monitoring

---

## Task 4 – CI/CD Improvements

Review the GitHub Actions workflow.

Enhance the pipeline please :D

---

## Task 5 – Production Deployment Design

Describe how you would deploy this application safely to production.

Include:

* Environment separation
* Promotion strategy
* Rollback process

---

# Deliverables

Please submit:

## 1. Updated Source Code

Please provide your forked repository in a public (or shared with us) version control platform.
Don't worry about making mistakes we are all human (I hope).
Please don't worry about squashing, it is better to have a full picture of your working style.
Please don't spend any money on this assessment creating profiles, we just want to know the bones of your project.

---

## 2. Project overview
Please take over this readme with a comprehensive overview of the project and the upgrades you have implemented.
We are not looking for a perfect solution.

We are interested in:

* Your thought process
* Security awareness
* Architecture decisions
* Trade-off analysis
* Operational considerations

Please include the next items you would complete in this task.


# Time Expectation

This assessment is intentionally broad. Please try and stay within the assessment time of **3–5 hours**.
Please focus on the areas you believe provide the highest value and explain any assumptions made during the exercise.
As mentioned we will be evaluating you on how to choose to spend your time, where you prioritise, and what you consider for future improvements.
We will review the code together in a future interview.
Good luck.
