
# ShopSmart – Auto-Scaling E-Commerce Web Infrastructure on AWS

## Project Overview

ShopSmart is a hands-on AWS cloud infrastructure project designed to demonstrate a highly available, scalable, and fault-tolerant web application deployment.

The project uses an Application Load Balancer to distribute incoming traffic across EC2 instances deployed in private subnets across two Availability Zones. EC2 Auto Scaling dynamically adjusts the number of instances based on CPU utilization and automatically replaces unhealthy instances.

## Project Objectives

- Design a secure, multi-AZ VPC architecture.
- Deploy a web application using Ubuntu and Nginx.
- Implement persistent storage using Amazon EBS.
- Create a reusable Golden AMI.
- Automate instance provisioning using Launch Templates.
- Implement load balancing and dynamic auto scaling.
- Monitor application infrastructure using Amazon CloudWatch.
- Configure email notifications using Amazon SNS.
- Validate high availability and automatic failure recovery.

## Architecture Diagram

![ShopSmart Architecture](architecture/ShopSmart_Archiitecture_Diagram.jpg)

## Technologies and AWS Services

| Service | Purpose |
|---|---|
| Amazon VPC | Isolated network infrastructure |
| Amazon EC2 | Web application hosting |
| Amazon EBS | Persistent block storage |
| Amazon AMI | Reusable server image |
| EBS Snapshots | Storage backup and recovery |
| Data Lifecycle Manager | Automated snapshot management |
| Internet Gateway | Internet connectivity |
| NAT Gateway | Outbound internet access for private instances |
| Security Groups | Network access control |
| Application Load Balancer | HTTP traffic distribution |
| Launch Template | Standardized EC2 provisioning |
| Auto Scaling Group | Dynamic scaling and instance recovery |
| Amazon CloudWatch | Monitoring and scaling alarms |
| Amazon SNS | Email notifications |
| AWS IAM | Role-based access management |
| AWS Systems Manager | Remote instance management |
| Ubuntu | Server operating system |
| Nginx | Web server |
| HTML and CSS | Web application |

## Network Architecture

- Region: `us-east-1` (N. Virginia)
- VPC CIDR: `10.30.0.0/16`

| Subnet | CIDR Block | Availability Zone |
|---|---|---|
| Public Subnet A | 10.30.1.0/24 | us-east-1a |
| Public Subnet B | 10.30.2.0/24 | us-east-1b |
| Private App Subnet A | 10.30.11.0/24 | us-east-1a |
| Private App Subnet B | 10.30.12.0/24 | us-east-1b |

The Application Load Balancer is deployed across both public subnets, while application instances operate within private subnets.

A NAT Gateway provides outbound internet connectivity without directly exposing application instances to the internet.

## Implementation

### 1. Network Infrastructure

Created a custom VPC, public and private subnets, route tables, Internet Gateway, NAT Gateway, and security groups.

### 2. Application Deployment

Launched an Ubuntu EC2 instance, installed Nginx, and deployed the ShopSmart web application.

### 3. EBS Storage Management

Performed EBS volume attachment, formatting, mounting, resizing, detachment, reattachment, and data persistence testing.

Created EBS snapshots and configured an automated snapshot lifecycle policy.

### 4. Golden AMI Creation

Created a custom Amazon Machine Image containing the preconfigured Nginx web server and ShopSmart application.

Validated the image by launching a separate EC2 instance.

### 5. Launch Template

Configured a Launch Template using the Golden AMI, application security group, IAM instance profile, and user data script.

### 6. Application Load Balancer

Configured an internet-facing Application Load Balancer with an HTTP listener and target group to distribute requests across healthy application instances.

### 7. Auto Scaling Group

Configured an Auto Scaling Group across two Availability Zones to maintain application availability and dynamically adjust instance capacity.

| Parameter | Configuration |
|---|---|
| Minimum Capacity | 2 |
| Desired Capacity | 2 |
| Maximum Capacity | 4 |
| Scaling Policy | Target Tracking |
| Metric | Average CPU Utilization |
| Target Value | 50% |
| Instance Warm-up | 300 seconds |

### 8. Monitoring and Notifications

Used Amazon CloudWatch to monitor CPU utilization and scaling activity.

Configured Amazon SNS to deliver email notifications for Auto Scaling events.

## Testing and Validation

| Test | Result |
|---|---|
| EBS volume attachment | Successful |
| EBS data persistence | Successful |
| AMI-based instance deployment | Successful |
| Application access through ALB | Successful |
| Automatic scale-out from 2 to 4 instances | Successful |
| Automatic scale-in from 4 to 2 instances | Successful |
| Unhealthy instance detection | Successful |
| Automatic unhealthy instance replacement | Successful |
| Application availability during instance failure | Successful |
| SNS email notification | Successful |

## Application Preview

![ShopSmart Application](screenshots/07-application-via-alb.png)

## Infrastructure Testing Evidence

### Successful Scale-Out

![Scale-Out](screenshots/09-ASG-successful-scale-out.png)

### Four Healthy Targets

![Healthy Targets](screenshots/11-ASG-four-healthy-targets.png)

### Unhealthy Instance Replacement

![Instance Replacement](screenshots/16-instance-replacement.png)

### SNS Notification

![SNS Notification](screenshots/18-sns-notification.png)

Additional implementation and testing evidence is available in the [screenshots directory](screenshots/).

## Repository Structure

```text
ShopSmart/
├── application/
│   └── index.html
├── architecture/
│   └── ShopSmart_Archiitecture_Diagram.jpg
├── documentation/
│   └── ShopSmart_Final_Report.pdf
├── screenshots/
├── scripts/
│   └── user-data.sh
├── .gitignore
└── README.md
```

## Project Documentation

The detailed project report includes architecture design, implementation methodology, testing evidence, an incident report, and a cost-optimization proposal.

[View Complete Project Report](documentation/ShopSmart_Final_Report.pdf)

## Key Learning Outcomes

- AWS networking and cloud infrastructure design.
- EC2 provisioning and Linux administration.
- EBS storage and backup management.
- Golden AMI-based deployment.
- Load balancing and horizontal scaling.
- Infrastructure monitoring and alerting.
- High availability and automated failure recovery.
- Cloud security and cost optimization.

## Project Status

Successfully implemented, tested, and documented.

 Billable infrastructure resources were removed after testing to avoid unnecessary AWS charges. The repository contains the application source code, architecture, documentation, and implementation evidence.

## Author

**Gundla Vamshidhar**

Aspiring DevOps and Cloud Engineer

GitHub: [Vamcdhar03](https://github.com/Vamcdhar03)
