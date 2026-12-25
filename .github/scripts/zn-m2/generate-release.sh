#!/bin/bash
set -euo pipefail

MANIFEST=$(ls "$FIRMWARE"/*.manifest | head -1)
TIME_VAR=$(date +%Y%m%d%H%M%S)

echo "TIME_VAR=$TIME_VAR" >> "$GITHUB_ENV"
echo "release_tag=${TIME_VAR}" >> "$GITHUB_OUTPUT"

touch release.txt
echo "## ZN-M2 固件" >> release.txt
echo "" >> release.txt
echo "### 变体说明" >> release.txt
echo "- **basic**: 纯净版，不含集客AC控制器" >> release.txt
echo "" >> release.txt
echo "详细包信息请查看 manifest 文件" >> release.txt

echo "release_name=ZN-M2 Passwall ${TIME_VAR}" >> "$GITHUB_OUTPUT"
