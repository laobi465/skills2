#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_INSTALL_DIR="$HOME/.skills2"

if [[ -t 1 ]]; then
  RED='\033[0;31m'
  GREEN='\033[0;32m'
  YELLOW='\033[1;33m'
  BLUE='\033[0;34m'
  MAGENTA='\033[0;35m'
  CYAN='\033[0;36m'
  BOLD='\033[1m'
  NC='\033[0m'
else
  RED=''
  GREEN=''
  YELLOW=''
  BLUE=''
  MAGENTA=''
  CYAN=''
  BOLD=''
  NC=''
fi

print_banner() {
  echo -e "${BOLD}${RED}"
  echo "  _   _           _        _ _ "
  echo " | | | |_ __   __| | ___  | (_)"
  echo " | | | | '_ \ / _\` |/ _ \ | | |"
  echo " | |_| | | | | (_| | (_) || | |"
  echo "  \___/|_| |_|\__,_|\___/ |_|_|"
  echo -e "${NC}"
  echo -e "${BOLD}Skills2 卸载程序${NC}"
  echo ""
}

detect_shell_config() {
  local shell_configs=()
  local shell_name="$(basename "${SHELL:-bash}")"

  if [[ -f "$HOME/.bashrc" ]]; then
    shell_configs+=("$HOME/.bashrc")
  fi
  if [[ -f "$HOME/.bash_profile" ]]; then
    shell_configs+=("$HOME/.bash_profile")
  fi
  if [[ -f "$HOME/.zshrc" ]]; then
    shell_configs+=("$HOME/.zshrc")
  fi
  if [[ -f "$HOME/.zprofile" ]]; then
    shell_configs+=("$HOME/.zprofile")
  fi

  if [[ ${#shell_configs[@]} -eq 0 ]]; then
    case "$shell_name" in
      zsh)
        shell_configs+=("$HOME/.zshrc")
        ;;
      *)
        shell_configs+=("$HOME/.bashrc")
        ;;
    esac
  fi

  echo "${shell_configs[@]}"
}

remove_from_path() {
  local install_dir="$1"
  local bin_dir="$install_dir/bin"
  local shell_configs
  shell_configs=($(detect_shell_config))
  local removed_any=false

  for config in "${shell_configs[@]}"; do
    if [[ -f "$config" ]]; then
      if grep -qF "$bin_dir" "$config" 2>/dev/null; then
        local temp_file
        temp_file="$(mktemp)"
        local in_skills2_block=false
        local skills2_marker_found=false

        while IFS= read -r line || [[ -n "$line" ]]; do
          if [[ "$line" == "# skills2 - Skills CLI Tool" ]]; then
            in_skills2_block=true
            skills2_marker_found=true
            continue
          fi

          if [[ "$in_skills2_block" == true ]]; then
            if [[ "$line" == *"$bin_dir"* ]]; then
              in_skills2_block=false
              continue
            fi
            if [[ -z "$line" ]]; then
              in_skills2_block=false
              continue
            fi
            in_skills2_block=false
          fi

          if [[ "$line" != *"$bin_dir"* ]]; then
            echo "$line" >> "$temp_file"
          fi
        done < "$config"

        mv "$temp_file" "$config"
        echo -e "${GREEN}已从 $config 中移除 PATH 配置${NC}"
        removed_any=true
      fi
    fi
  done

  if [[ "$removed_any" == false ]]; then
    echo -e "${YELLOW}未在 shell 配置文件中找到 skills2 PATH 配置${NC}"
  fi
}

do_uninstall() {
  local install_dir="$1"

  print_banner

  echo -e "${CYAN}安装目录：${BOLD}$install_dir${NC}"
  echo ""

  if [[ ! -d "$install_dir" ]]; then
    echo -e "${YELLOW}警告：安装目录不存在，似乎没有安装${NC}"
    echo ""
    read -p "是否继续清理 shell 配置文件中的 PATH？[y/N] " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
      echo -e "${YELLOW}卸载已取消${NC}"
      exit 0
    fi
  else
    echo -e "${RED}${BOLD}警告：此操作将删除 $install_dir 目录！${NC}"
    echo ""
    read -p "确认要卸载 skills2 吗？[y/N] " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
      echo -e "${YELLOW}卸载已取消${NC}"
      exit 0
    fi

    echo -e "${CYAN}正在删除安装目录...${NC}"
    rm -rf "$install_dir"
    echo -e "${GREEN}安装目录已删除${NC}"
    echo ""
  fi

  echo -e "${CYAN}正在清理 shell 配置文件...${NC}"
  remove_from_path "$install_dir"

  echo ""
  echo -e "${GREEN}${BOLD}卸载完成！${NC}"
  echo ""
  echo -e "${YELLOW}提示：请重新打开终端或运行以下命令使配置生效：${NC}"
  echo -e "  ${BOLD}hash -r${NC}"
}

main() {
  local install_dir="${1:-$DEFAULT_INSTALL_DIR}"

  if [[ "$install_dir" != /* ]]; then
    install_dir="$(pwd)/$install_dir"
  fi

  install_dir="${install_dir%/}"

  do_uninstall "$install_dir"
}

main "$@"
