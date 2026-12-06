#!/bin/bash
set -euo pipefail

script_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
if [ -d "$script_root/skills" ]; then
  source_root="$script_root/skills"
else
  source_root="$script_root"
fi

# Override only for an explicit alternative installation or verification.
target_root="${UX_SKILLS_DIR:-$HOME/.agents/skills}"
skill_names=(ux-requirements-analysis ux-user-research ux-competitive-analysis)

for skill_name in "${skill_names[@]}"; do
  source_file="$source_root/$skill_name/SKILL.md"
  if [ ! -f "$source_file" ]; then
    printf '缺少技能文件：%s\n请完整解压安装包后重试。\n' "$source_file" >&2
    exit 1
  fi
  if [ -e "$target_root/$skill_name" ] || [ -L "$target_root/$skill_name" ]; then
    if ! diff -rq "$source_root/$skill_name" "$target_root/$skill_name" >/dev/null 2>&1; then
      printf '保留已有的不同版本：%s\n请先备份或移走该技能，再运行安装。\n' "$target_root/$skill_name" >&2
      exit 1
    fi
  fi
done

mkdir -p "$target_root"
for skill_name in "${skill_names[@]}"; do
  if [ ! -e "$target_root/$skill_name" ] && [ ! -L "$target_root/$skill_name" ]; then
    cp -R "$source_root/$skill_name" "$target_root/$skill_name"
  fi
  printf '已安装：%s\n' "$target_root/$skill_name"
done

cat <<'USAGE'

安装完成：三套技能已安装到这台电脑的用户级目录。
请重新打开 Codex 或新建会话；同一台电脑、同一用户下的各项目均可使用。
此安装不会自动同步到其他电脑或新的云端机器。

建议手动调用：每次开始一项工作时，在消息中写明要使用的技能名称。
这样可以明确选择工作流，无需等待 AI 自动识别，也无需复制完整提示词。

需求分析：使用 $ux-requirements-analysis，先等待我提供项目资料。
用户调研：使用 $ux-user-research，承接已确认的项目背景与设计目标。
竞品分析：使用 $ux-competitive-analysis，围绕已确认的设计目标开始第一步。

进入工作流后，每完成一步回复“确认，进入下一步”即可，不必每条消息重复调用技能。
USAGE
