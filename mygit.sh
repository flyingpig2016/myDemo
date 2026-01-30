#!/bin/sh

COMMIT_MSG_FILE=$1
COMMIT_SOURCE=$2
SHA1=$3

# 仅当提交信息来源为空（即非 -m、-F、合并等场景）时处理
if [ -z "$COMMIT_SOURCE" ]; then
    # 获取当前分支名（短格式）
    BRANCH=$(git symbolic-ref --short HEAD)

    # 检查分支名是否包含任务编号（如 JIRA-1234）
    if [[ $BRANCH =~ (JIRA|BUG)-([0-9]+) ]]; then
        TICKET="${BASH_REMATCH[1]}-${BASH_REMATCH[2]}"
        # 在提交信息文件开头添加任务编号
        sed -i.bak "1s/^/$TICKET: /" "$COMMIT_MSG_FILE"
    fi
fi
