# Deploy an AWS EC2 Instance Using Terraform

This project demonstrates how to launch an Amazon EC2 instance using Terraform by keeping all configurable values in variables. Instead of modifying the Terraform code whenever you need a different instance type, AMI, or security group, you only update the variable values. This makes the configuration reusable, easier to maintain, and suitable for multiple environments such as development, testing, and production.

## Project Structure

```
terraform-ec2/
│── provider.tf
│── main.tf
│── variables.tf
│── terraform.tfvars
│── outputs.tf
```

### provider.tf

The `provider.tf` file tells Terraform which cloud provider to use and which AWS region to deploy resources in. Rather than hardcoding the region, it references a variable so the deployment location can be changed easily.

**Purpose**

* Configures the AWS provider.
* Uses a variable for the AWS region.
* Keeps the configuration flexible.

---

### variables.tf

This file defines all of the input variables required by the project.

Some examples include:

* AWS Region
* EC2 Instance Name
* AMI ID
* Instance Type
* Key Pair Name
* Subnet ID
* Security Group IDs
* Root Volume Size
* Root Volume Type
* Public IP Assignment

By defining these values as variables, the same Terraform code can be reused for different environments without modification.

---

### terraform.tfvars

The `terraform.tfvars` file contains the actual values for the variables.

For example, this is where you specify:

* Which AMI to use
* Whether the instance should be `t2.micro` or `t3.medium`
* Which VPC subnet to launch into
* Which Security Group to attach
* Which Key Pair should be used
* Storage size and volume type

If you want to create another environment, you only need to update this file instead of editing the Terraform configuration.

---

### main.tf

This file contains the resource definition that creates the EC2 instance.

It references the variables defined earlier instead of hardcoding values.

The EC2 instance configuration includes:

* Amazon Machine Image (AMI)
* Instance Type
* Key Pair
* Subnet
* Security Groups
* Public IP Assignment
* Root EBS Volume
* Tags

Terraform reads the values from `terraform.tfvars` and creates the instance accordingly.

---

### outputs.tf

After the deployment completes, Terraform displays useful information about the created instance.

Typical outputs include:

* EC2 Instance ID
* Public IP Address
* Private IP Address

These outputs make it easier to connect to the instance or use its information in other Terraform modules.

---

## Deployment Steps

Initialize the project:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

Create the infrastructure:

```bash
terraform apply
```

---

## Why Use Variables?

Using variables is considered a Terraform best practice because it separates the infrastructure code from the environment-specific values.

Some advantages include:

* Reuse the same code for multiple environments.
* Avoid editing Terraform files every time a value changes.
* Improve readability and maintainability.
* Reduce configuration errors.
* Make collaboration easier for teams.

---

## Resources Created

This project provisions:

* One Amazon EC2 Instance
* Root EBS Volume
* Existing VPC and Subnet Association
* Existing Security Group Association
* Existing Key Pair Association
* Resource Tags

---

## Skills Demonstrated

This project showcases experience with:

* Infrastructure as Code (IaC)
* Terraform Variables
* AWS EC2
* Amazon VPC
* Security Groups
* EBS Storage
* Key Pair Management
* Terraform Outputs
* AWS Provider Configuration
* Infrastructure Automation

---

## Learning Outcome

By completing this project, you will understand how Terraform organizes infrastructure into reusable files, how variables improve flexibility, and how to deploy AWS resources using a clean and maintainable Infrastructure as Code approach. This structure closely resembles how Terraform is commonly used in real-world DevOps projects.
