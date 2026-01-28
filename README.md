# 🚛 Infraestrutura & DevOps - Sistema de Gestão de Frotas

![Status](https://img.shields.io/badge/Status-Production-success)
![CI/CD](https://img.shields.io/badge/CI%2FCD-Coolify-purple)
![Docker](https://img.shields.io/badge/Container-Docker-blue)
![Server](https://img.shields.io/badge/VPS-Hostinger-orange)

## 📌 Sobre este Repositório

Este repositório atua como um **Portfólio de Infraestrutura e DevOps**.

O código-fonte da aplicação (React/TypeScript) é privado pois trata-se de um produto real em produção com dados sensíveis. Aqui, compartilho as configurações de **Docker, Nginx e o Pipeline de CI/CD** que desenvolvi para sustentar o sistema.

---

## 🏗️ Arquitetura da Solução

O objetivo foi criar um ambiente de alta disponibilidade, baixo custo e com deploy 100% automatizado.

### Tecnologias Utilizadas
* **Servidor:** VPS Linux (Ubuntu) na Hostinger.
* **Orquestração:** [Coolify](https://coolify.io/) (Self-hosted PaaS) para gestão de containers.
* **Web Server:** Nginx (Configurado como Proxy Reverso e para SPA).
* **Automação:** Webhooks do GitHub acionando builds automáticos.
* **Segurança:** Firewall configurado (UFW) e SSL Automático (Let's Encrypt).

---

## ⚙️ O Pipeline de CI/CD (Como funciona)

Implementei um fluxo de **Zero-Touch Deployment**. Eu não acesso o servidor para atualizar o site; o código faz isso sozinho.

1.  **Push:** Faço um commit na branch `master` do repositório privado.
2.  **Webhook:** O GitHub envia um sinal para o meu servidor VPS na porta 8000.
3.  **Build:** O Coolify recebe o sinal, baixa o código mais recente e inicia o build da imagem Docker.
4.  **Deploy:** O container antigo é substituído pelo novo em segundos, sem downtime perceptível.

---

## 🐳 Estratégia de Containerização (Docker)

Utilizei **Multi-stage Build** para garantir que a imagem final seja extremamente leve, contendo apenas os arquivos estáticos e o servidor Nginx, sem o peso do `node_modules`.

*Veja o arquivo `Dockerfile` neste repositório para detalhes da implementação.*

---

## 🛡️ Desafios de Engenharia Resolvidos

Durante o desenvolvimento da infraestrutura, solucionei problemas críticos:

### 1. Redes e Firewall
Configuração manual de regras de entrada/saída na VPS Hostinger para permitir a comunicação segura do Webhook sem expor o banco de dados.

---

## 📞 Contato

https://www.linkedin.com/in/paulo-vitor-souza
