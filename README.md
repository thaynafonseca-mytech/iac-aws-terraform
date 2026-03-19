# AWS Infrastructure Template - Terragrunt

Template simples para infraestrutura AWS com VPC, ECS, Load Balancer, EC2 VPN e RDS.

## 🚀 Quickstart

### 1. Clone e Configure
```bash
git clone <este-repo> meu-projeto
cd meu-projeto
```

### 2. ⚠️ CRÍTICO: Altere os Arquivos de Configuração

#### `customer/config.hcl` - **ARQUIVO MAIS IMPORTANTE**
```hcl
locals {
  aws_profile = "meu-profile"  # ← SEU PROFILE AWS (OBRIGATÓRIO)
}
```
**Este arquivo define qual conta AWS será usada. SEM ELE NADA FUNCIONA!**

#### `customer/us-east-1/prd/root.hcl`
```hcl
locals {
  account_id = "123456789012"     # ← SEU ACCOUNT ID
}
```

#### `customer/us-east-1/prd/vars.hcl`
```hcl
locals {
  domain = "meudominio.com.br"                       # ← SEU DOMÍNIO
  certificate_arn = "arn:aws:acm:us-east-1:..."      # ← SEU CERTIFICADO
}
```

### 3. Deploy da Infraestrutura
```bash
cd customer/us-east-1/prd

# Deploy VPC primeiro
cd vpc/main && terragrunt apply && cd ../..

# Deploy ALB
cd load-balancer/alb/public/services && terragrunt apply && cd ../../../..

# Deploy EC2 VPN
cd ec2/commons/vpn && terragrunt apply && cd ../../..

# Deploy ECS
cd ecs/cluster/app-services && terragrunt apply
cd services/api && terragrunt apply && cd ../../..

# Deploy RDS
cd rds/app-db && terragrunt apply
```

## 📁 Estrutura

```
customer/
├── config.hcl                        # ⚠️ CRÍTICO: Profile AWS
└── sa-east-1/prd/
    ├── root.hcl                       # Configuração base
    ├── vars.hcl                       # Variáveis externas
    ├── _common_deps/                  # Dependências compartilhadas
    │   ├── vpc.hcl
    │   └── alb.hcl
    ├── vpc/main/terragrunt.hcl       # VPC com subnets
    ├── load-balancer/alb/public/
    │   └── services/terragrunt.hcl   # ALB público com HTTPS
    ├── ec2/commons/vpn/terragrunt.hcl # EC2 para VPN
    ├── ecs/cluster/app-services/
    │   ├── terragrunt.hcl            # ECS Cluster Fargate
    │   └── services/api/terragrunt.hcl # ECS Service
    └── rds/app-db/terragrunt.hcl     # MySQL com Secrets Manager
```

## 🎯 O que Você Tem

- **VPC** com subnets públicas, privadas e de banco
- **ALB** público com HTTPS e certificado SSL
- **EC2** para VPN (OpenVPN)
- **ECS** cluster Fargate com service de API
- **RDS** MySQL com Secrets Manager
- **Backend S3** para estados Terraform
- **Tags** automáticas em todos os recursos

## 🔧 Comandos Úteis

```bash
# Ver plano de todos os recursos
terragrunt run-all plan

# Aplicar todos os recursos
terragrunt run-all apply

# Destruir tudo (cuidado!)
terragrunt run-all destroy

# Ver dependências
terragrunt graph-dependencies
```

## 📝 Próximos Passos

1. Configure OpenVPN na EC2
2. Adicione listener rules no ALB
3. Configure DNS no Route53
4. Adicione monitoramento CloudWatch
5. Configure backup automático

Pronto! Sua infraestrutura básica está funcionando.
