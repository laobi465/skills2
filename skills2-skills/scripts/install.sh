#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_ROOT="$(dirname "$SCRIPT_DIR")"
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
  echo -e "${BOLD}${CYAN}"
  echo "  ____  _    _ _ ____   ___  "
  echo " / ___|| | _(_) |___ \ / _ \ "
  echo " \___ \| |/ / | | __) | | | |"
  echo "  ___) |   <| | |/ __/| |_| |"
  echo " |____/|_|\_\_|_|_____|\___/ "
  echo -e "${NC}"
  echo -e "${BOLD}Skills2 安装程序${NC}"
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

path_already_added() {
  local config_file="$1"
  local bin_dir="$2"
  grep -qF "$bin_dir" "$config_file" 2>/dev/null
}

add_to_path() {
  local install_dir="$1"
  local bin_dir="$install_dir/bin"
  local shell_configs
  shell_configs=($(detect_shell_config))

  echo -e "${YELLOW}检测到以下 shell 配置文件：${NC}"
  for config in "${shell_configs[@]}"; do
    echo -e "  ${BLUE}$config${NC}"
  done
  echo ""

  local add_path=true
  read -p "是否将 skills2 添加到 PATH 环境变量？[Y/n] " -n 1 -r
  echo ""
  if [[ $REPLY =~ ^[Nn]$ ]]; then
    add_path=false
  fi

  if [[ "$add_path" == true ]]; then
    local path_line="export PATH=\"$bin_dir:\$PATH\""
    local added_any=false

    for config in "${shell_configs[@]}"; do
      if [[ -f "$config" ]]; then
        if path_already_added "$config" "$bin_dir"; then
          echo -e "${YELLOW}PATH 已在 $config 中配置，跳过${NC}"
        else
          echo "" >> "$config"
          echo "# skills2 - Skills CLI Tool" >> "$config"
          echo "$path_line" >> "$config"
          echo -e "${GREEN}已添加 PATH 到 $config${NC}"
          added_any=true
        fi
      else
        echo "" > "$config"
        echo "# skills2 - Skills CLI Tool" >> "$config"
        echo "$path_line" >> "$config"
        echo -e "${GREEN}已创建 $config 并添加 PATH${NC}"
        added_any=true
      fi
    done

    if [[ "$added_any" == true ]]; then
      echo ""
      echo -e "${YELLOW}提示：请运行以下命令使配置生效，或重新打开终端：${NC}"
      echo -e "  ${BOLD}source ${shell_configs[0]}${NC}"
    fi
  fi
}

do_install() {
  local install_dir="$1"

  print_banner

  echo -e "${CYAN}安装目录：${BOLD}$install_dir${NC}"
  echo ""

  if [[ -d "$install_dir" ]]; then
    echo -e "${YELLOW}警告：安装目录已存在！${NC}"
    echo ""
    read -p "是否覆盖现有安装？[y/N] " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
      echo -e "${RED}安装已取消${NC}"
      exit 0
    fi
    echo -e "${YELLOW}正在删除旧版本...${NC}"
    rm -rf "$install_dir"
  fi

  echo -e "${CYAN}正在复制文件...${NC}"
  mkdir -p "$install_dir"
  cp -R "$SKILLS_ROOT"/* "$install_dir/"
  chmod +x "$install_dir/bin/skills2"

  echo -e "${GREEN}文件复制完成${NC}"
  echo ""

  add_to_path "$install_dir"

  echo ""
  echo -e "${GREEN}${BOLD}安装成功！${NC}"
  echo ""
  echo -e "${CYAN}使用说明：${NC}"
  echo -e "  ${BOLD}skills2 list${NC}       列出所有技能"
  echo -e "  ${BOLD}skills2 show <name>${NC}  查看技能详情"
  echo -e "  ${BOLD}skills2 copy <name>${NC}  复制技能到剪贴板"
  echo -e "  ${BOLD}skills2 help${NC}       查看帮助"
  echo ""
  echo -e "${CYAN}安装目录：${BOLD}$install_dir${NC}"
}

main() {
  local install_dir="${1:-$DEFAULT_INSTALL_DIR}"

  if [[ "$install_dir" != /* ]]; then
    install_dir="$(pwd)/$install_dir"
  fi

  install_dir="${install_dir%/}"

  do_install "$install_dir"
}

main "$@"
