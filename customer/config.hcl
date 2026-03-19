# ⚠️  ARQUIVO CRÍTICO - DEFINE A CONTA AWS DO CLIENTE ⚠️
# 
# Este arquivo é FUNDAMENTAL para o funcionamento correto do Terragrunt.
# Ele define qual profile AWS será usado em TODOS os recursos.
#
# INSTRUÇÕES:
# 1. Altere "default" para o profile AWS específico do cliente
# 2. O profile deve existir em ~/.aws/credentials
# 3. O profile deve ter as permissões necessárias para criar recursos
#
# EXEMPLO:
# aws_profile = "cliente-producao"
# aws_profile = "mytech-dev"
# aws_profile = "projeto-x"

locals {
  aws_profile = "default"  # 🔴 ALTERAR: profile AWS específico do cliente
}
