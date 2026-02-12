#!/usr/bin/env bash
set -euo pipefail

# Detecta o diretório raiz do projeto (2 níveis acima)
PROJ_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
echo "Projeto: $PROJ_DIR"

has_cmd() { command -v "$1" >/dev/null 2>&1; }

if ! has_cmd git; then
  echo "git não encontrado. Instale o git e execute este script novamente."
  exit 1
fi

if ! has_cmd flutter; then
  echo -e "\nFlutter não encontrado no PATH."
  read -r -p "Deseja clonar o SDK Flutter em \$HOME/flutter e adicionar ao PATH? [y/N]: " ans
  if [[ "$ans" =~ ^[Yy]$ ]]; then
    if [ -d "$HOME/flutter" ]; then
      echo "$HOME/flutter já existe. Pulando clone."
    else
      echo "Clonando Flutter (branch stable) em $HOME/flutter..."
      git clone https://github.com/flutter/flutter.git -b stable "$HOME/flutter" || { echo "Clone falhou"; exit 1; }
    fi
    read -r -p "Deseja adicionar 'export PATH=\"\$PATH:\$HOME/flutter/bin\"' ao seu ~/.bashrc? [y/N]: " ans2
    if [[ "$ans2" =~ ^[Yy]$ ]]; then
      echo 'export PATH="$PATH:$HOME/flutter/bin"' >> "$HOME/.bashrc"
      export PATH="$PATH:$HOME/flutter/bin"
      echo "Adicionado ao ~/.bashrc e PATH atual. Feche o terminal ou rode 'source ~/.bashrc' se necessário."
    else
      echo "Não adicionado. Para usar flutter nesta sessão rode:"
      echo "  export PATH=\"\$PATH:\$HOME/flutter/bin\""
    fi
  else
    echo "Instalação do Flutter cancelada. Saindo."
    exit 1
  fi
fi

echo -e "\nExecutando 'flutter doctor' (pode pedir permissões/instalações)..."
flutter doctor || true

echo -e "\nAtualizando dependências do projeto..."
cd "$PROJ_DIR"
flutter pub get

echo -e "\nDispositivos detectados:" 
flutter devices || true

read -r -p "Deseja rodar o app agora? [y/N]: " runans
if [[ "$runans" =~ ^[Yy]$ ]]; then
  echo "Rodando o app. Pressione CTRL+C para parar. Para especificar dispositivo use '-d <id>'" 
  flutter run
else
  echo "Pronto. Execute 'flutter run' quando quiser."
fi

exit 0
