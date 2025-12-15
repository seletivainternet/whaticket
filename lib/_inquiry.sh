#!/bin/bash

get_mysql_root_password() {
  mysql_root_password="95135789"
  print_banner
  printf "${WHITE} 💻 Senha do usuário Deploy e Banco de Dados definida automaticamente como ${mysql_root_password}${GRAY_LIGHT}\n\n"
}

get_instancia_add() {
  instancia_add="empresa01"
  print_banner
  printf "${WHITE} 💻 Instância definida automaticamente como ${instancia_add}${GRAY_LIGHT}\n\n"
}

get_max_whats() {
  max_whats=9999
  print_banner
  printf "${WHITE} 💻 Qtde de Conexões/Whats da ${instancia_add} definida automaticamente como ${max_whats}${GRAY_LIGHT}\n\n"
}

get_max_user() {
  max_user=9999
  print_banner
  printf "${WHITE} 💻 Qtde de Usuários/Atendentes da ${instancia_add} definida automaticamente como ${max_user}${GRAY_LIGHT}\n\n"
}

get_frontend_url() {
  
  print_banner
  printf "${WHITE} 💻 Digite o domínio do FRONTEND/PAINEL para a ${instancia_add} (Ex. https://painel.SEUDOMINIO.com.br):${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " frontend_url
}

get_backend_url() {
  
  print_banner
  printf "${WHITE} 💻 Digite o domínio do BACKEND/API para a ${instancia_add} (Ex. https://painelapp.SEUDOMINIO.com.br) :${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " backend_url
}

get_frontend_port() {
  frontend_port=3001
  print_banner
  printf "${WHITE} 💻 Porta do FRONTEND da ${instancia_add} definida automaticamente como ${frontend_port}${GRAY_LIGHT}\n\n"
}

get_backend_port() {
  backend_port=4001
  print_banner
  printf "${WHITE} 💻 Porta do BACKEND definida automaticamente como ${backend_port}${GRAY_LIGHT}\n\n"
}

get_redis_port() {
  redis_port=5001
  print_banner
  printf "${WHITE} 💻 Porta do REDIS/AGENDAMENTO MSG da ${instancia_add} definida automaticamente como ${redis_port}${GRAY_LIGHT}\n\n"
}

get_deploy_email() {
  deploy_email="email@gmail.com"
  print_banner
  printf "${WHITE} 💻 E-mail para SSL/Certbot definido automaticamente como ${deploy_email}${GRAY_LIGHT}\n\n"
}

get_empresa_delete() {
  
  print_banner
  printf "${WHITE} 💻 Digite o nome da Instância/Empresa que será Deletada (Digite o mesmo nome de quando instalou):${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " empresa_delete
}

get_empresa_atualizar() {
  
  print_banner
  printf "${WHITE} 💻 Digite o nome da Instância/Empresa que deseja Atualizar (Digite o mesmo nome de quando instalou):${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " empresa_atualizar
}

get_empresa_bloquear() {
  
  print_banner
  printf "${WHITE} 💻 Digite o nome da Instância/Empresa que deseja Bloquear (Digite o mesmo nome de quando instalou):${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " empresa_bloquear
}

get_empresa_desbloquear() {
  
  print_banner
  printf "${WHITE} 💻 Digite o nome da Instância/Empresa que deseja Desbloquear (Digite o mesmo nome de quando instalou):${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " empresa_desbloquear
}

get_empresa_dominio() {
  
  print_banner
  printf "${WHITE} 💻 Digite o nome da Instância/Empresa que deseja Alterar os Dominios (Atenção para alterar os dominios precisa digitar os 2, mesmo que vá alterar apenas 1):${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " empresa_dominio
}

get_alter_frontend_url() {
  
  print_banner
  printf "${WHITE} 💻 Digite o NOVO domínio do FRONTEND/PAINEL para a ${empresa_dominio}:${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " alter_frontend_url
}

get_alter_backend_url() {
  
  print_banner
  printf "${WHITE} 💻 Digite o NOVO domínio do BACKEND/API para a ${empresa_dominio}:${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " alter_backend_url
}

get_alter_frontend_port() {
  
  print_banner
  printf "${WHITE} 💻 Digite a porta do FRONTEND da Instância/Empresa ${empresa_dominio}; A porta deve ser a mesma informada durante a instalação ${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " alter_frontend_port
}

get_alter_backend_port() {
  
  print_banner
  printf "${WHITE} 💻 Digite a porta do BACKEND da Instância/Empresa ${empresa_dominio}; A porta deve ser a mesma informada durante a instalação ${GRAY_LIGHT}"
  printf "\n\n"
  read -p "> " alter_backend_port
}

get_urls() {
  get_mysql_root_password
  get_instancia_add
  get_max_whats
  get_max_user
  get_frontend_url
  get_backend_url
  get_frontend_port
  get_backend_port
  get_redis_port
  get_deploy_email
  
  # Configurações automáticas do Redis
  redis_host="127.0.0.1"
  redis_password="${mysql_root_password}"
  
  printf "\n${GREEN}   ✅ Redis configurado automaticamente:${GRAY_LIGHT}"
  printf "\n${GREEN}      Host: localhost | Senha: mesma do banco${GRAY_LIGHT}\n"
  sleep 2
}

software_update() {
  get_empresa_atualizar
  frontend_update
  backend_update
}

software_delete() {
  get_empresa_delete
  deletar_tudo
}

software_bloquear() {
  get_empresa_bloquear
  configurar_bloqueio
}

software_desbloquear() {
  get_empresa_desbloquear
  configurar_desbloqueio
}

software_dominio() {
  get_empresa_dominio
  get_alter_frontend_url
  get_alter_backend_url
  get_alter_frontend_port
  get_alter_backend_port
  configurar_dominio
}

inquiry_options() {

  print_banner
  printf "${WHITE} 💻 Bem vindo(a) ao Gerenciador Whaticket Advanced, iniciando instalação automática...${GRAY_LIGHT}"
  printf "\n\n"
  printf "\n"

  # pula a leitura e executa diretamente a opção 0
  option=0

  case "${option}" in
    0)
      get_urls
      ;;

    1)
      software_update
      exit
      ;;

    2)
      software_delete
      exit
      ;;

    3)
      software_bloquear
      exit
      ;;

    4)
      software_desbloquear
      exit
      ;;

    5)
      software_dominio
      exit
      ;;

    *)
      exit
      ;;
  esac
}
