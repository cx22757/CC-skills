#!/bin/bash

# 输入判断
if [ -z "$prid" ] && [ -z "$1" ]; then
  echo "错误：未提供 PR ID"
  echo "用法: prid=<PR_ID> $0 或 $0 <PR_ID>"
  exit 1
fi

# 优先使用参数，其次使用环境变量
if [ -n "$1" ]; then
  prid=$1
fi

# 验证 prid 是否为正整数
if ! [[ "$prid" =~ ^[1-9][0-9]*$ ]]; then
  echo "错误：PR ID 必须为正整数，当前值为 '${prid}'"
  exit 1
fi

git fetch origin refs/merge-requests/${prid}/head:pr_${prid} || git fetch origin refs/pull/${prid}/head:pr_${prid}

if [ $? -ne 0 ]; then
  echo "PR #${prid} 不存在或无法访问！"
  exit 1
fi

echo "PR #${prid} 已成功拉取到分支 pr_${prid}"