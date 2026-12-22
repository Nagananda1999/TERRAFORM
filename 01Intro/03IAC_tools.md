# Infrastructure as Code (IaC) Tools

**IaC** = defining and managing infrastructure through code instead of manual clicks in a console.

Plain shell scripts can do this, but they become hard to maintain as infrastructure grows. IaC tools solve this.

## IaC Tool Categories

| Category | Purpose | Tools |
|---|---|---|
| **Configuration Management** | Install and manage software on existing servers, databases, network devices | Ansible, Chef, Puppet, SaltStack |
| **Server Templating** | Build pre-configured images of VMs or containers | Docker, Packer, Vagrant |
| **Provisioning** | Create infrastructure using declarative code | Terraform, CloudFormation |

### 1. Configuration Management
- Manages software on **existing** infrastructure
- **Idempotent**: running it again only changes what's needed

### 2. Server Templating
- Creates images with software pre-installed (e.g., AWS AMI, Docker image)
- Supports **immutable infrastructure**: replace servers instead of updating them

### 3. Provisioning
- Creates infrastructure (VMs, networks, databases) from code
- **Terraform**: works with any cloud provider
- **CloudFormation**: AWS only
