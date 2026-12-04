#!/bin/bash
# 把设计稿中登记的引用文件内容写入 skill-design.html，并检查引用是否只有一层。
#
# 用法：bash embed-resources.sh <skill-design.html 的路径>
#
# 读取 FLOW_DATA_START 与 FLOW_DATA_END 之间登记的 resources 路径，
# 按相对于 skill-design.html 所在目录的位置读取文件，
# 把内容写入 RES_CONTENT_START 与 RES_CONTENT_END 之间；
# 再检查 references/ 下的文件有没有提到其他登记的文件。
#
# 退出状态：0 完成；1 有文件找不到，或有引用超过一层；2 用法错误或页面不是由模板生成。
# 只用 bash 3.2 的语法和 awk、sed、grep 等通用命令，macOS、Linux 和 Windows 的 Git Bash 都能直接运行。

set -u

if [ $# -ne 1 ]; then
  echo "用法：bash embed-resources.sh <skill-design.html 的路径>"
  exit 2
fi

page=$1
if [ ! -f "$page" ]; then
  echo "找不到页面：$page"
  exit 2
fi
dir=$(cd "$(dirname "$page")" && pwd)

if ! grep -q '^/\* FLOW_DATA_START' "$page" || ! grep -q '^/\* RES_CONTENT_START' "$page" || ! grep -q '^/\* RES_CONTENT_END \*/' "$page"; then
  echo "没有找到 FLOW_DATA 或 RES_CONTENT 标记，请确认页面由模板生成。"
  exit 2
fi

# 登记的路径，每行一个
paths=$(sed -n '/^\/\* FLOW_DATA_START/,/^\/\* FLOW_DATA_END/p' "$page" \
  | grep -o "path: *['\"][^'\"]*['\"]" \
  | sed "s/^path: *['\"]//; s/['\"]\$//")

# 把标准输入转成 JavaScript 字符串的内容；< 转义，避免文件中的 </script> 打断页面脚本
escape() {
  LC_ALL=C awk '{ gsub(/\\/, "\\\\"); gsub(/"/, "\\\""); gsub(/\t/, "\\t"); gsub(/\r/, "\\r"); gsub(/</, "\\u003c"); printf "%s\\n", $0 }'
}

blob=$(mktemp)
out=$(mktemp)
trap 'rm -f "$blob" "$out"' EXIT

count=0
missing=""
first=1
{
  printf 'const RES_CONTENT = {'
  while IFS= read -r rel; do
    [ -n "$rel" ] || continue
    if [ -f "$dir/$rel" ]; then
      [ $first -eq 1 ] || printf ','
      first=0
      printf '"%s":"' "$rel"
      escape < "$dir/$rel"
      printf '"'
      count=$((count + 1))
    else
      missing="$missing$rel
"
    fi
  done <<EOF
$paths
EOF
  printf '};\n'
} > "$blob"

awk -v blob="$blob" '
  /^\/\* RES_CONTENT_START/ { print; while ((getline line < blob) > 0) print line; skip = 1; next }
  /^\/\* RES_CONTENT_END \*\// { skip = 0 }
  !skip { print }
' "$page" > "$out"
cat "$out" > "$page"

echo "已写入 $count 个文件的内容。"
status=0

while IFS= read -r rel; do
  [ -n "$rel" ] || continue
  echo "未找到：$rel"
  status=1
done <<EOF
$missing
EOF

# 引用只有一层：references/ 下的文件不得提到其他登记的文件
while IFS= read -r rel; do
  case "$rel" in references/*) ;; *) continue ;; esac
  [ -f "$dir/$rel" ] || continue
  while IFS= read -r other; do
    [ -n "$other" ] && [ "$other" != "$rel" ] || continue
    if grep -qF "$(basename "$other")" "$dir/$rel"; then
      echo "引用超过一层：$rel 提到了 $other"
      status=1
    fi
  done <<EOF
$paths
EOF
done <<EOF
$paths
EOF

exit $status
