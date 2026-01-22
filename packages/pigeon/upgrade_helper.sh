#!/bin/bash
# Pigeon 升级辅助脚本
# 用于查找需要更新的文件和配置

set -e

echo "=========================================="
echo "Pigeon 升级辅助工具"
echo "从 11.0.1 升级到 26.1.6"
echo "=========================================="
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 项目根目录
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PIGEON_DIR="$PROJECT_ROOT/packages/pigeon"

echo "项目根目录: $PROJECT_ROOT"
echo "Pigeon 目录: $PIGEON_DIR"
echo ""

# 1. 查找使用 dartHostTestHandler 的文件
echo -e "${YELLOW}1. 查找使用 dartHostTestHandler 的文件（需要移除）:${NC}"
FILES_WITH_DART_HOST_TEST=$(find "$PROJECT_ROOT/packages" -name "*.dart" -type f -exec grep -l "dartHostTestHandler" {} \; 2>/dev/null || true)
if [ -z "$FILES_WITH_DART_HOST_TEST" ]; then
    echo -e "${GREEN}✓ 未找到使用 dartHostTestHandler 的文件${NC}"
else
    echo -e "${RED}✗ 找到以下文件需要更新:${NC}"
    echo "$FILES_WITH_DART_HOST_TEST" | while read -r file; do
        echo "  - $file"
    done
fi
echo ""

# 2. 查找使用 dartTestOut 的文件
echo -e "${YELLOW}2. 查找使用 dartTestOut 的文件（需要移除）:${NC}"
FILES_WITH_DART_TEST_OUT=$(find "$PROJECT_ROOT/packages" -name "*.dart" -type f -exec grep -l "dartTestOut" {} \; 2>/dev/null || true)
if [ -z "$FILES_WITH_DART_TEST_OUT" ]; then
    echo -e "${GREEN}✓ 未找到使用 dartTestOut 的文件${NC}"
else
    echo -e "${RED}✗ 找到以下文件需要更新:${NC}"
    echo "$FILES_WITH_DART_TEST_OUT" | while read -r file; do
        echo "  - $file"
    done
fi
echo ""

# 3. 查找所有 pigeon 定义文件
echo -e "${YELLOW}3. 查找所有 pigeon 定义文件:${NC}"
PIGEON_FILES=$(find "$PROJECT_ROOT/packages" -path "*/pigeons/*.dart" -type f 2>/dev/null || true)
if [ -z "$PIGEON_FILES" ]; then
    echo -e "${RED}✗ 未找到 pigeon 定义文件${NC}"
else
    echo -e "${GREEN}✓ 找到以下 pigeon 定义文件:${NC}"
    echo "$PIGEON_FILES" | while read -r file; do
        echo "  - $file"
    done
    echo ""
    echo "文件总数: $(echo "$PIGEON_FILES" | wc -l | tr -d ' ')"
fi
echo ""

# 4. 查找所有生成的代码文件
echo -e "${YELLOW}4. 查找所有生成的代码文件（需要重新生成）:${NC}"
GENERATED_FILES=$(find "$PROJECT_ROOT/packages" -type f \( \
    -name "*.g.dart" \
    -o -name "*.g.kt" \
    -o -name "*.g.swift" \
    -o -name "*.g.h" \
    -o -name "*.g.m" \
    -o -name "*.g.cpp" \
    -o -name "Messages.ets" \
    -o -name "*.g.ets" \
\) 2>/dev/null | grep -v ".git" || true)
if [ -z "$GENERATED_FILES" ]; then
    echo -e "${YELLOW}⚠ 未找到生成的代码文件${NC}"
else
    echo -e "${GREEN}✓ 找到以下生成的代码文件:${NC}"
    echo "$GENERATED_FILES" | head -20
    if [ $(echo "$GENERATED_FILES" | wc -l | tr -d ' ') -gt 20 ]; then
        echo "... 还有更多文件（总共 $(echo "$GENERATED_FILES" | wc -l | tr -d ' ') 个）"
    fi
fi
echo ""

# 5. 检查当前版本
echo -e "${YELLOW}5. 检查当前版本:${NC}"
if [ -f "$PIGEON_DIR/pubspec.yaml" ]; then
    CURRENT_VERSION=$(grep "^version:" "$PIGEON_DIR/pubspec.yaml" | sed 's/version: //' | tr -d ' ')
    echo "  pubspec.yaml 版本: $CURRENT_VERSION"
fi

if [ -f "$PIGEON_DIR/lib/generator_tools.dart" ]; then
    TOOLS_VERSION=$(grep "const String pigeonVersion" "$PIGEON_DIR/lib/generator_tools.dart" | sed "s/.*'\(.*\)'.*/\1/")
    echo "  generator_tools.dart 版本: $TOOLS_VERSION"
fi
echo ""

# 6. 查找 OHOS 相关的 pigeon 使用
echo -e "${YELLOW}6. 查找 OHOS 相关的 pigeon 使用:${NC}"
OHOS_PIGEON_FILES=$(find "$PROJECT_ROOT/packages" -type f \( \
    -name "*.dart" -exec grep -l "arkTSOut\|arkTSOptions" {} \; \
    -o -name "*.ets" -type f \
\) 2>/dev/null | grep -v ".git" | head -10 || true)
if [ -z "$OHOS_PIGEON_FILES" ]; then
    echo -e "${YELLOW}⚠ 未找到 OHOS 相关的 pigeon 文件${NC}"
else
    echo -e "${GREEN}✓ 找到以下 OHOS 相关文件:${NC}"
    echo "$OHOS_PIGEON_FILES" | while read -r file; do
        echo "  - $file"
    done
fi
echo ""

# 7. 检查 Flutter/Dart 版本
echo -e "${YELLOW}7. 检查 Flutter/Dart 版本:${NC}"
if command -v flutter &> /dev/null; then
    FLUTTER_VERSION=$(flutter --version | head -1 | sed 's/Flutter //' | awk '{print $1}')
    DART_VERSION=$(flutter --version | grep "Dart" | awk '{print $2}')
    echo "  Flutter 版本: $FLUTTER_VERSION"
    echo "  Dart 版本: $DART_VERSION"
    
    # 检查版本是否满足要求
    FLUTTER_MAJOR=$(echo "$FLUTTER_VERSION" | cut -d. -f1)
    FLUTTER_MINOR=$(echo "$FLUTTER_VERSION" | cut -d. -f2)
    if [ "$FLUTTER_MAJOR" -gt 3 ] || ([ "$FLUTTER_MAJOR" -eq 3 ] && [ "$FLUTTER_MINOR" -ge 35 ]); then
        echo -e "  ${GREEN}✓ Flutter 版本满足要求 (>= 3.35)${NC}"
    else
        echo -e "  ${RED}✗ Flutter 版本不满足要求 (需要 >= 3.35)${NC}"
    fi
    
    DART_MAJOR=$(echo "$DART_VERSION" | cut -d. -f1)
    DART_MINOR=$(echo "$DART_VERSION" | cut -d. -f2)
    if [ "$DART_MAJOR" -gt 3 ] || ([ "$DART_MAJOR" -eq 3 ] && [ "$DART_MINOR" -ge 9 ]); then
        echo -e "  ${GREEN}✓ Dart 版本满足要求 (>= 3.9)${NC}"
    else
        echo -e "  ${RED}✗ Dart 版本不满足要求 (需要 >= 3.9)${NC}"
    fi
else
    echo -e "${RED}✗ 未找到 flutter 命令${NC}"
fi
echo ""

# 8. 查找使用 ProxyApi 的测试文件（可能需要更新构造函数名）
echo -e "${YELLOW}8. 查找可能使用 ProxyApi 构造函数的测试文件:${NC}"
TEST_FILES=$(find "$PROJECT_ROOT/packages" -type f \( -name "*test*.dart" -o -name "*Test*.dart" \) 2>/dev/null | head -10 || true)
if [ -z "$TEST_FILES" ]; then
    echo -e "${YELLOW}⚠ 未找到测试文件${NC}"
else
    echo -e "${GREEN}✓ 找到测试文件，请手动检查是否使用了 ProxyApi 构造函数${NC}"
    echo "  （构造函数名从 MyApi() 改为 pigeon_MyApi()）"
fi
echo ""

# 9. 总结
echo "=========================================="
echo "检查完成"
echo "=========================================="
echo ""
echo "下一步操作建议:"
echo "1. 查看 UPGRADE_PLAN.md 了解详细升级步骤"
echo "2. 备份所有相关文件"
echo "3. 创建新的 Git 分支"
echo "4. 按照升级计划逐步执行"
echo ""
