Siga este passo a passo para rodar este projeto em qualquer máquina (Windows, Mac ou Linux).

1. Pré-requisitos
Antes de começar, certifique-se de ter instalado:

AWS CLI

Terraform

Git

2. Configurar Credenciais AWS
Você precisa de uma conta AWS com permissões de Administrador. Configure suas credenciais no terminal:

Bash
aws configure
# Cole sua Access Key ID
# Cole sua Secret Access Key
# Default region name: us-east-1
# Default output format: json
3. Clonar o Repositório
Baixe o código para sua máquina:

Bash
git clone [https://github.com/SEU-USUARIO/Boot-Camp-Quick-Order-S.A.git](https://github.com/SEU-USUARIO/Boot-Camp-Quick-Order-S.A.git)
cd Boot-Camp-Quick-Order-S.A
4. Inicializar o Terraform
Este comando baixa os plugins necessários da AWS:

Bash
terraform init
5. Planejar a Execução
Veja o que será criado antes de aplicar (boa prática):

Bash
terraform plan
6. Aplicar (Deploy)
Execute a criação da infraestrutura.

⏳ Atenção: A criação do Cluster EKS demora entre 15 a 20 minutos. O terminal pode parecer "travado" durante a criação do recurso aws_eks_cluster. Isso é normal, aguarde.

Bash
terraform apply -auto-approve
