# 🚀 Infraestrutura - Boot Camp Quick Order S.A.

Este guia fornece o passo a passo detalhado para provisionar a infraestrutura do projeto utilizando Terraform na AWS. O procedimento é compatível com **Windows**, **Mac** e **Linux**.

---

## 📋 1. Pré-requisitos

Antes de iniciar, certifique-se de ter as seguintes ferramentas instaladas em sua máquina:

* [AWS CLI](https://aws.amazon.com/cli/) (Interface de Linha de Comando da AWS)
* [Terraform](https://www.terraform.io/downloads) (Infraestrutura como Código)
* [Git](https://git-scm.com/downloads) (Versionamento de Código)

---

## 🛠️ 2. Configurar Credenciais AWS

Para que o Terraform possa criar recursos, você precisa de uma conta AWS com permissões de **Administrador**. Configure suas credenciais executando o comando abaixo:

```bash
aws configure
