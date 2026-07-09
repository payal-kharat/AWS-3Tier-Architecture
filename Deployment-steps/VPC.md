# Step 1: Create AWS Network Infrastructure

## Create VPC

Create a VPC with the following CIDR Block.

| Resource | Value |
|----------|-------|
| VPC Name | Three-Tier-VPC |
| CIDR | 10.0.0.0/16 |

---

## Create Subnets

Create three subnets in different Availability Zones.

| Subnet | CIDR | Type |
|---------|------|------|
| Public Subnet | 10.0.1.0/24 | Public |
| Application Subnet | 10.0.2.0/24 | Private |
| Database Subnet | 10.0.3.0/24 | Private |

---

## Create Internet Gateway

- Create Internet Gateway
- Attach it to the VPC

---

## Create NAT Gateway

Create NAT Gateway inside the Public Subnet.

Allocate an Elastic IP while creating the NAT Gateway.

---

## Configure Route Tables

### Public Route Table

```
Destination        Target

0.0.0.0/0          Internet Gateway
```

Associate

- Public Subnet

---

### Private Route Table

```
Destination        Target

0.0.0.0/0          NAT Gateway
```

Associate

- Application Subnet
- Database Subnet

---

## Result

✔ VPC Created

✔ Internet Gateway Attached

✔ NAT Gateway Created

✔ Route Tables Configured